extends Control

@onready var status_label: Label = $VBoxContainer/StatusLabel
@onready var time_watch: Node = $TimeWatch

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	TimeController.time_paused.connect(_update_status)
	TimeController.time_unpaused.connect(_update_status)
	TimeController.actually_paused.connect(_update_status)
	TimeController.actually_unpaused.connect(_update_status)
	_update_status()

func _on_toggle_time_pressed() -> void:
	time_watch.toggle_time()

func _on_pause_menu_pressed() -> void:
	TimeController.set_menu_paused(not TimeController.menu_paused)

func _update_status() -> void:
	if TimeController.menu_paused:
		status_label.text = "State: MENU PAUSED (timeScale = 0.0)"
	elif TimeController.time_paused_state:
		status_label.text = "State: TIME STOPPED (timeScale = 0.05)"
	else:
		status_label.text = "State: RUNNING (timeScale = 1.0)"
