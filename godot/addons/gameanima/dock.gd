@tool
extends VBoxContainer

## 游戏魂编辑器面板（v0.2：问一句 / 方案账 / 决策 / 角色与 SOP）。
## 界面文案走 _T()，en / zh 两套；内容语言随 UI 语言传给服务端 lang 参数（ga_recall）。

# ---- i18n ----
const STRINGS := {
	"title": {"en": "GameAnima Design Assistant", "zh": "游戏魂 设计助手"},
	"api_key": {"en": "API key", "zh": "API 密钥"},
	"save": {"en": "Save", "zh": "保存"},
	"clear": {"en": "Clear", "zh": "清除"},
	"tab_ask": {"en": "Ask", "zh": "问一句"},
	"tab_plan": {"en": "Plan", "zh": "方案账"},
	"tab_decide": {"en": "Decide", "zh": "决策"},
	"tab_roles": {"en": "Roles & SOP", "zh": "角色与 SOP"},
	"question": {"en": "Ask a design question…", "zh": "输入设计问题…"},
	"ask": {"en": "Ask", "zh": "问一句"},
	"plan_module": {"en": "Plan check: module/topic", "zh": "方案账：模块/主题"},
	"check": {"en": "Check plan", "zh": "查方案账"},
	"decide_q": {"en": "Decision question (≤500 chars)", "zh": "决策问题（≤500 字）"},
	"decide_facts": {"en": "Facts (optional): target_score=1000; turns=8; legal_trajectory=true", "zh": "已知事实（可选）：target_score=1000; turns=8; legal_trajectory=true"},
	"decide": {"en": "Decide", "zh": "出决策"},
	"role": {"en": "Role", "zh": "角色"},
	"get_role": {"en": "Get role & workflow", "zh": "取角色工作流"},
	"refresh_sop": {"en": "Load SOP list", "zh": "载入 SOP 列表"},
	"sop": {"en": "SOP", "zh": "SOP"},
	"key_saved": {"en": "Key saved (EditorSettings).", "zh": "密钥已存入编辑器设置。"},
	"key_cleared": {"en": "Key cleared.", "zh": "密钥已清除。"},
	"no_key": {"en": "No API key. Enter it above and Save.", "zh": "没有密钥，请在上方填写并保存。"},
	"loading": {"en": "Querying…", "zh": "查询中…"},
	"err": {"en": "Error: %s", "zh": "出错：%s"},
	"empty": {"en": "(no result)", "zh": "（无结果）"},
	"missing_facts": {"en": "Not enough info. Still need: %s", "zh": "信息不足，还需补充：%s"},
	"unsupported": {"en": "Out of scope: %s", "zh": "超出可编排范围：%s"},
}

var _client: RefCounted
var _http: HTTPRequest
var _lang := "en"
var _pending := ""  # recall / plan / decide / role / sop_list / sop_one

var _title: Label
var _key_edit: LineEdit
var _save_btn: Button
var _clear_btn: Button
var _lang_btn: OptionButton
# ask
var _q_edit: LineEdit
var _ask_btn: Button
# plan
var _plan_edit: LineEdit
var _check_btn: Button
# decide
var _decide_edit: LineEdit
var _facts_edit: LineEdit
var _domain_opt: OptionButton
var _decide_btn: Button
# roles / sop
var _role_opt: OptionButton
var _role_btn: Button
var _sop_btn: Button
var _sop_opt: OptionButton
# output
var _status: Label
var _out: RichTextLabel

const ROLES := [
	["numeric_designer", "数值策划"],
	["system_designer", "系统策划"],
	["level_designer", "关卡策划"],
	["narrative_designer", "叙事策划"],
	["economy_designer", "商业化策划"],
	["monetization_designer", "变现策划"],
	["competitive_researcher", "竞品研究"],
	["retention_analyst", "留存分析"],
	["maintainer", "维护"],
	["inspector", "巡检"],
]

func set_client(c: RefCounted) -> void:
	_client = c

func _ready() -> void:
	_build_ui()
	_http = _client.get_http_node()
	add_child(_http)
	_client.request_done.connect(_on_request_done)
	_apply_lang()

func _mk(label_key: String) -> Label:
	var l := Label.new()
	l.name = label_key
	add_child(l)
	return l

func _build_ui() -> void:
	_title = _mk("title")

	var key_row := HBoxContainer.new()
	_key_edit = LineEdit.new(); _key_edit.secret = true
	_key_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	key_row.add_child(_key_edit)
	_save_btn = Button.new(); _save_btn.pressed.connect(_on_save_key); key_row.add_child(_save_btn)
	_clear_btn = Button.new(); _clear_btn.pressed.connect(_on_clear_key); key_row.add_child(_clear_btn)
	add_child(key_row)

	var lang_row := HBoxContainer.new()
	var ll := Label.new(); ll.text = "Lang"; lang_row.add_child(ll)
	_lang_btn = OptionButton.new(); _lang_btn.add_item("English", 0); _lang_btn.add_item("中文", 1)
	_lang_btn.item_selected.connect(_on_lang_selected)
	lang_row.add_child(_lang_btn)
	add_child(lang_row)

	var tabs := TabContainer.new()
	tabs.size_flags_vertical = Control.SIZE_FILL
	tabs.custom_minimum_size = Vector2(0, 96)
	add_child(tabs)

	# --- Ask tab ---
	var ask_v := VBoxContainer.new(); ask_v.name = "ask_tab"
	_q_edit = LineEdit.new(); ask_v.add_child(_q_edit)
	_ask_btn = Button.new(); _ask_btn.pressed.connect(_on_ask); ask_v.add_child(_ask_btn)
	tabs.add_child(ask_v)

	# --- Plan tab ---
	var plan_v := VBoxContainer.new(); plan_v.name = "plan_tab"
	_plan_edit = LineEdit.new(); plan_v.add_child(_plan_edit)
	_check_btn = Button.new(); _check_btn.pressed.connect(_on_check); plan_v.add_child(_check_btn)
	tabs.add_child(plan_v)

	# --- Decide tab ---
	var dec_v := VBoxContainer.new(); dec_v.name = "decide_tab"
	_decide_edit = LineEdit.new(); dec_v.add_child(_decide_edit)
	_facts_edit = LineEdit.new(); dec_v.add_child(_facts_edit)
	var dom_row := HBoxContainer.new()
	_domain_opt = OptionButton.new()
	_domain_opt.add_item("auto", 0); _domain_opt.add_item("numeric", 1); _domain_opt.add_item("system", 2)
	_domain_opt.selected = 1  # 默认 numeric（多数决策是数值）；用户可切
	dom_row.add_child(_domain_opt)
	_decide_btn = Button.new(); _decide_btn.pressed.connect(_on_decide); dom_row.add_child(_decide_btn)
	dec_v.add_child(dom_row)
	tabs.add_child(dec_v)

	# --- Roles/SOP tab ---
	var role_v := VBoxContainer.new(); role_v.name = "roles_tab"
	var role_row1 := HBoxContainer.new()
	_role_opt = OptionButton.new()
	for i in ROLES.size():
		_role_opt.add_item(ROLES[i][0], i)
	role_row1.add_child(_role_opt)
	_role_btn = Button.new(); _role_btn.pressed.connect(_on_role); role_row1.add_child(_role_btn)
	role_v.add_child(role_row1)
	var role_row2 := HBoxContainer.new()
	_sop_btn = Button.new(); _sop_btn.pressed.connect(_on_sop_refresh); role_row2.add_child(_sop_btn)
	_sop_opt = OptionButton.new(); _sop_opt.item_selected.connect(_on_sop_load); role_row2.add_child(_sop_opt)
	role_v.add_child(role_row2)
	tabs.add_child(role_v)

	_status = Label.new()
	add_child(_status)

	_out = RichTextLabel.new()
	_out.bbcode_enabled = true
	_out.fit_content = true
	_out.scroll_active = true
	_out.custom_minimum_size = Vector2(0, 200)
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
	_decide_edit.placeholder_text = _T("decide_q")
	_facts_edit.placeholder_text = _T("decide_facts")
	_decide_btn.text = _T("decide")
	_role_btn.text = _T("get_role")
	_sop_btn.text = _T("refresh_sop")
	var tabs := _find_tabs(self)
	if tabs:
		tabs.set_tab_title(0, _T("tab_ask"))
		tabs.set_tab_title(1, _T("tab_plan"))
		tabs.set_tab_title(2, _T("tab_decide"))
		tabs.set_tab_title(3, _T("tab_roles"))
	if _lang_btn:
		_lang_btn.selected = 1 if _lang == "zh" else 0
	if _client:
		_key_edit.text = _client.get_api_key()

func _find_tabs(n: Node) -> TabContainer:
	for c in n.get_children():
		if c is TabContainer:
			return c
		var r := _find_tabs(c)
		if r:
			return r
	return null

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

func _begin(kind: String) -> void:
	_pending = kind
	_status.text = _T("loading")
	_out.text = ""

func _on_ask() -> void:
	var q := _q_edit.text.strip_edges()
	if q == "":
		return
	_begin("recall")
	_client.call_tool("ga_recall", {"query": q, "top": 5, "lang": ("zh-CN" if _lang == "zh" else "en")})

func _on_check() -> void:
	var m := _plan_edit.text.strip_edges()
	if m == "":
		return
	_begin("plan")
	_client.call_tool("ga_plan_check", {"query": m})

func _on_decide() -> void:
	var q := _decide_edit.text.strip_edges()
	if q == "":
		return
	_begin("decide")
	var args := {"question": q, "domain": _domain_opt.get_item_text(_domain_opt.selected)}
	var facts := _parse_facts(_facts_edit.text)
	if not facts.is_empty():
		args["facts"] = facts
	_client.call_tool("ga_decide", args)

func _parse_facts(s: String) -> Dictionary:
	var d := {}
	for pair in s.split(";", false):
		var kv := pair.split("=", true, 1)
		if kv.size() != 2:
			continue
		var k := kv[0].strip_edges()
		var v := kv[1].strip_edges()
		if k == "":
			continue
		if v == "true":
			d[k] = true
		elif v == "false":
			d[k] = false
		elif v.is_valid_int():
			d[k] = int(v)
		elif v.is_valid_float():
			d[k] = float(v)
		else:
			d[k] = v
	return d

func _on_role() -> void:
	_begin("role")
	var role_id: String = ROLES[_role_opt.selected][0]
	_client.call_tool("ga_role", {"role": role_id})

func _on_sop_refresh() -> void:
	_begin("sop_list")
	_client.call_tool("ga_sop", {})

func _on_sop_load(idx: int) -> void:
	if _sop_opt.get_item_id(idx) <= 0 and _sop_opt.get_item_text(idx) == "":
		return
	_begin("sop_one")
	var sid := int(_sop_opt.get_item_metadata(idx))
	_client.call_tool("ga_sop", {"id": str(sid)})

func _on_request_done(ok: bool, payload: Dictionary, err: String) -> void:
	if err == "NO_KEY":
		_status.text = _T("no_key")
		return
	if not ok:
		_status.text = _T("err") % err
		return
	_status.text = ""
	_out.text = _render(_pending, payload)

func _render(kind: String, p: Dictionary) -> String:
	match kind:
		"recall":
			return _render_recall(p)
		"plan":
			return _render_plan(p)
		"decide":
			return _render_decide(p)
		"role":
			return _render_role(p)
		"sop_list":
			return _render_sop_list(p)
		"sop_one":
			return str(p.get("text", _T("empty")))
	return JSON.stringify(p)

func _render_recall(p: Dictionary) -> String:
	if p.has("items") and typeof(p["items"]) == TYPE_ARRAY:
		var lines := PackedStringArray()
		for it in p["items"]:
			if typeof(it) == TYPE_DICTIONARY:
				var d: Dictionary = it
				var en_name := str(d.get("title", ""))
				var zh_name := str(d.get("name", ""))
				var nm := en_name if (_lang == "en" and en_name != "") else (zh_name if zh_name != "" else en_name)
				lines.append("[b]%s[/b]\n%s\n%s\n" % [nm, str(d.get("snip", "")), str(d.get("url", ""))])
		return _T("empty") if lines.size() == 0 else "\n".join(lines)
	return JSON.stringify(p)

func _render_plan(p: Dictionary) -> String:
	if p.has("found"):
		if bool(p["found"]):
			var pl: Variant = p.get("plan", {})
			if typeof(pl) == TYPE_DICTIONARY:
				var pd: Dictionary = pl
				return "[b]%s[/b]\n%s\n%s" % [str(pd.get("title", "")), str(pd.get("kind", "")), str(pd.get("ref", ""))]
			return JSON.stringify(p)
		return _T("empty")
	return JSON.stringify(p)

func _render_decide(p: Dictionary) -> String:
	var st := str(p.get("status", ""))
	if st == "insufficient":
		var mf: Array = p.get("missing_facts", [])
		var names := PackedStringArray()
		for x in mf:
			names.append(str(x))
		return _T("missing_facts") % ", ".join(names)
	if st == "unsupported":
		return _T("unsupported") % str(p.get("reason", ""))
	var du: Variant = p.get("decision_unit", {})
	if typeof(du) != TYPE_DICTIONARY:
		return JSON.stringify(p)
	var o: Dictionary = du
	var lines := PackedStringArray()
	var diag: Variant = o.get("diagnosis", {})
	if typeof(diag) == TYPE_DICTIONARY:
		lines.append("[b]%s[/b]" % str((diag as Dictionary).get("problem", "")))
	var opts: Variant = o.get("options", {})
	if typeof(opts) == TYPE_DICTIONARY:
		var alts: Variant = (opts as Dictionary).get("alternatives", [])
		if typeof(alts) == TYPE_ARRAY:
			for a in alts:
				if typeof(a) == TYPE_DICTIONARY:
					var ad: Dictionary = a
					lines.append("[b]%s. %s[/b]\n%s\n[i]cost:[/i] %s\n[i]risk:[/i] %s" % [
						str(ad.get("id", "")), str(ad.get("title", "")), str(ad.get("action", "")), str(ad.get("cost", "")), str(ad.get("risk", ""))])
	var calc: Variant = o.get("calculation", {})
	if typeof(calc) == TYPE_DICTIONARY:
		var cd: Dictionary = calc
		lines.append("[b]Calculation[/b] (%s)\n%s" % [str(cd.get("status", "")), str(cd.get("formula", ""))])
		var vars_: Variant = cd.get("variables", [])
		if typeof(vars_) == TYPE_ARRAY:
			for v in vars_:
				if typeof(v) == TYPE_DICTIONARY:
					var vd: Dictionary = v
					lines.append("  %s = %s" % [str(vd.get("name", "")), str(vd.get("value", ""))])
	return "\n".join(lines) if lines.size() > 0 else JSON.stringify(p)

func _render_role(p: Dictionary) -> String:
	var lines := PackedStringArray()
	lines.append("[b]%s[/b] (%s)" % [str(p.get("title", "")), str(p.get("role", ""))])
	lines.append(str(p.get("sop", "")))
	lines.append(str(p.get("description", "")))
	var msgs: Variant = p.get("messages", [])
	if typeof(msgs) == TYPE_ARRAY and msgs.size() > 0:
		var m0: Variant = msgs[0]
		if typeof(m0) == TYPE_DICTIONARY:
			var c: Variant = (m0 as Dictionary).get("content", {})
			if typeof(c) == TYPE_DICTIONARY:
				lines.append("\n" + str((c as Dictionary).get("text", "")))
	return "\n".join(lines)

func _render_sop_list(p: Dictionary) -> String:
	var items: Variant = p.get("items", [])
	if typeof(items) == TYPE_ARRAY:
		_sop_opt.clear()
		for it in items:
			if typeof(it) == TYPE_DICTIONARY:
				var d: Dictionary = it
				var idx := _sop_opt.item_count
				_sop_opt.add_item("%s · %s" % [str(d.get("id", "")), str(d.get("title", ""))], idx)
				_sop_opt.set_item_metadata(idx, d.get("id"))
		return _T("empty") if items.size() == 0 else ("Loaded %d SOP. Pick one above." % items.size() if _lang == "en" else "已载入 %d 条 SOP，在上方选择。" % items.size())
	return JSON.stringify(p)
