extends Node2D


var box_node: PackedScene = preload('res://02-Build/Scenes/Box/Box.tscn')

@export var box_manager: BoxManager
@export var is_work: bool = true
@export var time_for_spawn: float = 2.0

@export var direction_to: Vector2 = Vector2(1, 0)
@export var speed: float = 25.0

@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.wait_time = time_for_spawn
	if is_work:
		timer.start()
	else:
		timer.stop()

func _on_timer_timeout() -> void:
	if box_manager.box_dictionary.size() >= box_manager.box_spawn_limit:
		return
		
	var new_object = box_node.instantiate()
	var data_to_manager: Dictionary
	
	new_object.position = position
	
	data_to_manager['node'] = new_object
	data_to_manager['move_to'] = null
	data_to_manager['direction'] = direction_to
	data_to_manager['speed'] = speed
	
	box_manager.box_dictionary[new_object] = data_to_manager
	box_manager.add_child(new_object)
