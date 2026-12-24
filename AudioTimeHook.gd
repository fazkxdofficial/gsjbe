extends Node

@export var world_bus_name: String = "World"
@export var ducked_db: float = -12.0
@export var normal_db: float = 0.0

var _world_bus_idx: int = -1

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_world_bus_idx = AudioServer.get_bus_index(world_bus_name)
	TimeController.time_paused.connect(_on_time_paused)
	TimeController.time_unpaused.connect(_on_time_unpaused)
	TimeController.actually_paused.connect(_on_time_paused)
	TimeController.actually_unpaused.connect(_on_time_unpaused)

func _on_time_paused() -> void:
	if _world_bus_idx >= 0:
		AudioServer.set_bus_volume_db(_world_bus_idx, ducked_db)

func _on_time_unpaused() -> void:
	if _world_bus_idx >= 0:
		AudioServer.set_bus_volume_db(_world_bus_idx, normal_db)
