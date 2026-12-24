extends Node

@export var animator: AnimationPlayer
@export var sfx_time_stop: AudioStreamPlayer
@export var sfx_time_resume: AudioStreamPlayer
@export var shader_max_distance: float = 0.5
@export var shader_min_distance: float = 0.2

var _is_holding: bool = false
var _succeeded: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	RenderingServer.global_shader_parameter_set("MaxDistance", shader_max_distance)
	RenderingServer.global_shader_parameter_set("MinDistance", shader_min_distance)

func on_hold_pressed() -> void:
	if TimeController.menu_paused or not TimeController.has_watch:
		return

	_is_holding = true
	_set_stopping_anim(true)

	if not TimeController.time_paused_state:
		if sfx_time_stop:
			sfx_time_stop.play()
	else:
		if sfx_time_resume:
			sfx_time_resume.play()

func on_hold_released() -> void:
	if not _is_holding:
		return

	_is_holding = false
	_set_stopping_anim(false)

	if not _succeeded:
		if sfx_time_stop:
			sfx_time_stop.stop()
		if sfx_time_resume:
			sfx_time_resume.stop()
	else:
		_succeeded = false
		toggle_time()

func toggle_time() -> void:
	if TimeController.menu_paused or not TimeController.has_watch:
		return
	TimeController.set_time_paused(not TimeController.time_paused_state)

func mark_charge_succeeded() -> void:
	_succeeded = true

func _set_stopping_anim(active: bool) -> void:
	if animator and animator.has_animation("StoppingTime"):
		if active:
			animator.play("StoppingTime")
		else:
			animator.stop()
