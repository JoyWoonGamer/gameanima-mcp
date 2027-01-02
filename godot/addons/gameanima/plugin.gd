@tool
extends EditorPlugin

## GameAnima · Godot 设计助手（编辑器内面板，远程 MCP 直连）
## 纯 GDScript、无配套 server；只出站 HTTPS 到 gameanima.com。
## 一期两区：问一句（ga_route/ga_recall）＋方案账（ga_plan_check）。

const GameAnimaClient = preload("res://addons/gameanima/mcp_client.gd")
const GameAnimaPanel = preload("res://addons/gameanima/dock.gd")

var _dock: Control

func _enter_tree() -> void:
	_dock = GameAnimaPanel.new()
	_dock.name = "GameAnimaDock"
	_dock.set_client(GameAnimaClient.new())
	add_control_to_dock(EditorPlugin.DOCK_SLOT_RIGHT_BL, _dock)

func _exit_tree() -> void:
	if is_instance_valid(_dock):
		remove_control_from_docks(_dock)
		_dock.queue_free()
		_dock = null
