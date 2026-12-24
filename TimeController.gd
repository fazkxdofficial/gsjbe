extends Node

signal time_paused
signal time_unpaused
signal actually_paused
signal actually_unpaused

var time_paused_state: bool = false
var menu_paused: bool = false
var has_watch: bool = true

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func set_time_paused(paused: bool) -> void:
	if menu_paused:
		return
	if time_paused_state == paused:
		return

	time_paused_state = paused
	if paused:
		time_paused.emit()
		Engine.time_scale = 0.05
	else:
		Engine.time_scale = 1.0
		time_unpaused.emit()

func set_menu_paused(paused: bool) -> void:
	if menu_paused == paused:
		return

	menu_paused = paused
	if paused:
		get_tree().paused = true
		Engine.time_scale = 0.0
		actually_paused.emit()
	else:
		Engine.time_scale = 0.05 if time_paused_state else 1.0
		get_tree().paused = false
		actually_unpaused.emit()
