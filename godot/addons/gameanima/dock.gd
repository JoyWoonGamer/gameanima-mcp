@tool
extends VBoxContainer

## 游戏魂编辑器面板（一期：问一句 + 方案账）。
## 界面文案走 _T()，en / zh 两套；内容语言随 UI 语言传给服务端 lang 参数。

# ---- i18n（界面文案，键 → {en, zh}）----
const STRINGS := {
	"title": {"en": "GameAnima Design Assistant", "zh": "游戏魂 设计助手"},
	"api_key": {"en": "API key", "zh": "API 密钥"},
	"save": {"en": "Save", "zh": "保存"},
	"clear": {"en": "Clear", "zh": "清除"},
	"question": {"en": "Ask a design question…", "zh": "输入设计问题…"},
	"ask": {"en": "Ask", "zh": "问一句"},
	"plan_module": {"en": "Plan check: module/topic", "zh": "方案账：模块/主题"},
	"check": {"en": "Check plan", "zh": "查方案账"},
	"key_saved": {"en": "Key saved (EditorSettings).", "zh": "密钥已存入编辑器设置。"},
	"key_cleared": {"en": "Key cleared.", "zh": "密钥已清除。"},
	"no_key": {"en": "No API key. Enter it above and Save.", "zh": "没有密钥，请在上方填写并保存。"},
	"loading": {"en": "Querying…", "zh": "查询中…"},
	"rate": {"en": "Rate-limited, retry in %d ms.", "zh": "触发限流，%d 毫秒后重试。"},
	"err": {"en": "Error: %s", "zh": "出错：%s"},
	"empty": {"en": "(no result)", "zh": "（无结果）"},
}

var _client: RefCounted
var _http: HTTPRequest
var _lang := "en"

var _title: Label
var _key_edit: LineEdit
var _q_edit: LineEdit
var _plan_edit: LineEdit
var _out: RichTextLabel
var _status: Label
var _save_btn: Button
var _clear_btn: Button
var _ask_btn: Button
var _check_btn: Button
var _lang_btn: OptionButton

func set_client(c: RefCounted) -> void:
	_client = c

func _ready() -> void:
	_build_ui()
	_http = _client.get_http_node()
	add_child(_http)
	_client.request_done.connect(_on_request_done)
	_apply_lang()

func _build_ui() -> void:
	_title = Label.new()
	add_child(_title)

	var key_row := HBoxContainer.new()
	_key_edit = LineEdit.new()
	_key_edit.secret = true
	_key_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	key_row.add_child(_key_edit)
	_save_btn = Button.new()
	_save_btn.pressed.connect(_on_save_key)
	key_row.add_child(_save_btn)
	_clear_btn = Button.new()
	_clear_btn.pressed.connect(_on_clear_key)
	key_row.add_child(_clear_btn)
	add_child(key_row)

	var lang_row := HBoxContainer.new()
	var lang_label := Label.new()
	lang_label.text = "Lang"
	lang_row.add_child(lang_label)
	_lang_btn = OptionButton.new()
	_lang_btn.add_item("English", 0)
	_lang_btn.add_item("中文", 1)
	_lang_btn.item_selected.connect(_on_lang_selected)
	lang_row.add_child(_lang_btn)
	add_child(lang_row)

	_q_edit = LineEdit.new()
	add_child(_q_edit)
	_ask_btn = Button.new()
	_ask_btn.pressed.connect(_on_ask)
	add_child(_ask_btn)

	_plan_edit = LineEdit.new()
	add_child(_plan_edit)
	_check_btn = Button.new()
	_check_btn.pressed.connect(_on_check)
	add_child(_check_btn)

	_status = Label.new()
	add_child(_status)

	_out = RichTextLabel.new()
	_out.bbcode_enabled = true
	_out.fit_content = true
	_out.scroll_active = true
	_out.custom_minimum_size = Vector2(0, 220)
	_out.size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_child(_out)

func _T(key: String) -> String:
	var e: Dictionary = STRINGS.get(key, {})
	return str(e.get(_lang, e.get("en", key)))

func _apply_lang() -> void:
	_title.text = _T("title")
	_key_edit.placeholder_text = _T("api_key")
	_save_btn.text = _T("save")
	_clear_btn.text = _T("clear")
	_q_edit.placeholder_text = _T("question")
	_ask_btn.text = _T("ask")
	_plan_edit.placeholder_text = _T("plan_module")
	_check_btn.text = _T("check")
	if _lang_btn:
		_lang_btn.selected = 1 if _lang == "zh" else 0
	if _client:
		_key_edit.text = _client.get_api_key()

func _on_lang_selected(idx: int) -> void:
	_lang = "en" if idx == 0 else "zh"
	_apply_lang()

func _on_save_key() -> void:
	_client.set_api_key(_key_edit.text.strip_edges())
	_status.text = _T("key_saved")

func _on_clear_key() -> void:
	_client.set_api_key("")
	_key_edit.text = ""
	_status.text = _T("key_cleared")

func _on_ask() -> void:
	var q := _q_edit.text.strip_edges()
	if q == "":
		return
	_status.text = _T("loading")
	_out.text = ""
	_client.call_tool("ga_recall", {"query": q, "top": 5, "lang": ("zh-CN" if _lang == "zh" else "en")})

func _on_check() -> void:
	var m := _plan_edit.text.strip_edges()
	if m == "":
		return
	_status.text = _T("loading")
	_out.text = ""
	_client.call_tool("ga_plan_check", {"query": m})

func _on_request_done(ok: bool, payload: Dictionary, err: String) -> void:
	if err == "NO_KEY":
		_status.text = _T("no_key")
		return
	if not ok:
		_status.text = _T("err") % err
		return
	_status.text = ""
	_out.text = _render(payload)

func _render(p: Dictionary) -> String:
	# ga_recall：items[]（name/title/url/snip）
	if p.has("items") and typeof(p["items"]) == TYPE_ARRAY:
		var lines := PackedStringArray()
		for it in p["items"]:
			if typeof(it) == TYPE_DICTIONARY:
				var d: Dictionary = it
				var nm := str(d.get("name", d.get("title", "")))
				var url := str(d.get("url", ""))
				var snip := str(d.get("snip", ""))
				lines.append("[b]%s[/b]\n%s\n%s\n" % [nm, snip, url])
		if lines.size() == 0:
			return _T("empty")
		return "\n".join(lines)
	# ga_plan_check：found / plan
	if p.has("found"):
		if bool(p["found"]):
			var pl: Variant = p.get("plan", {})
			if typeof(pl) == TYPE_DICTIONARY:
				var pd: Dictionary = pl
				return "[b]%s[/b]\n%s\n%s" % [str(pd.get("title", "")), str(pd.get("kind", "")), str(pd.get("ref", ""))]
			return JSON.stringify(p)
		return _T("empty")
	return JSON.stringify(p)
