@tool
extends RefCounted

## 远程 MCP 客户端：POST https://gameanima.com/mcp（JSON-RPC 2.0，无状态，免 initialize）
## 服务端返回纯 JSON（Content-Type: application/json），无需 SSE。
## key 只存 EditorSettings，不入 project.godot、不入 git。

signal request_done(ok: bool, payload: Dictionary, err: String)

const ENDPOINT := "https://gameanima.com/mcp"
const SETTING_KEY := "gameanima/api_key"

var _http: HTTPRequest
var _pending_tool: String = ""

func _init() -> void:
	_http = HTTPRequest.new()
	_http.timeout = 30.0
	# 由调用方 add_child 到场景树后才会发请求
	if _http.is_inside_tree():
		_http.request_completed.connect(_on_completed)

## 调用方在把本对象挂进树前，需保证 _http 也进了树。这里暴露节点给外部挂。
func get_http_node() -> HTTPRequest:
	if not _http.request_completed.is_connected(_on_completed):
		_http.request_completed.connect(_on_completed)
	return _http

func _settings() -> EditorSettings:
	# 只在编辑器环境有；运行时（headless --script / 导出游戏）返回 null，改走环境变量
	if not Engine.is_editor_hint():
		return null
	if not EditorInterface.has_method("get_editor_settings"):
		return null
	return EditorInterface.get_editor_settings()

func get_api_key() -> String:
	var s := _settings()
	if s != null and s.has_setting(SETTING_KEY):
		var v := str(s.get_setting(SETTING_KEY))
		if v.strip_edges() != "":
			return v
	# 回退：无编辑器环境（headless / CI）或未保存时读环境变量
	return OS.get_environment("GAMEANIMA_API_KEY")

func set_api_key(v: String) -> void:
	var s := _settings()
	if s == null:
		return
	s.set_setting(SETTING_KEY, v)

## 调一个工具。args 为参数字典。
func call_tool(tool: String, args: Dictionary) -> void:
	var key := get_api_key()
	if key.strip_edges() == "":
		request_done.emit(false, {}, "NO_KEY")
		return
	var body := {
		"jsonrpc": "2.0",
		"id": 1,
		"method": "tools/call",
		"params": {"name": tool, "arguments": args},
	}
	var headers := PackedStringArray([
		"Authorization: Bearer " + key,
		"Content-Type: application/json",
		"Accept: application/json",
	])
	_pending_tool = tool
	var err := _http.request(ENDPOINT, headers, HTTPClient.METHOD_POST, JSON.stringify(body))
	if err != OK:
		request_done.emit(false, {}, "REQ_ERR_%d" % err)

func _on_completed(result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	if result != HTTPRequest.RESULT_SUCCESS:
		request_done.emit(false, {}, "NET_%d" % result)
		return
	if code != 200:
		request_done.emit(false, {}, "HTTP_%d" % code)
		return
	var text := body.get_string_from_utf8()
	var parsed: Variant = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		request_done.emit(false, {}, "BAD_JSON")
		return
	var root: Dictionary = parsed
	if root.has("error"):
		var e: Variant = root["error"]
		request_done.emit(false, {}, str(e))
		return
	# 解包 MCP：result.content[0].text 内是工具自身的 JSON 串；优先 structuredContent
	var payload: Dictionary = {}
	var result_obj: Variant = root.get("result", {})
	if typeof(result_obj) == TYPE_DICTIONARY:
		var ro: Dictionary = result_obj
		if ro.has("structuredContent") and typeof(ro["structuredContent"]) == TYPE_DICTIONARY:
			payload = ro["structuredContent"]
		elif ro.has("content") and typeof(ro["content"]) == TYPE_ARRAY and ro["content"].size() > 0:
			var c0: Variant = ro["content"][0]
			if typeof(c0) == TYPE_DICTIONARY and c0.has("text"):
				var inner: Variant = JSON.parse_string(str(c0["text"]))
				if typeof(inner) == TYPE_DICTIONARY:
					payload = inner
	request_done.emit(true, payload, "")
