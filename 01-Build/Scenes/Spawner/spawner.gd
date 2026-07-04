extends Node2D


var object_to_spawn = preload("res://01-Build/Scenes/Objects/Object_box.tscn")

@export var obj_manager_path: Node2D

@export var speed: float = 25.0
@export var move_to_point: Marker2D

func _on_timer_timeout() -> void:
	var new_object = object_to_spawn.instantiate()
	var data_to_manager: Dictionary
	
	new_object.position = position
	
	data_to_manager['node'] = new_object
	
	data_to_manager['next_target'] = move_to_point.global_position
	data_to_manager['move_to'] = data_to_manager['next_target']
	
	data_to_manager['speed'] = speed
	
	obj_manager_path.object_dictionary[new_object] = data_to_manager
	obj_manager_path.add_child(new_object)
