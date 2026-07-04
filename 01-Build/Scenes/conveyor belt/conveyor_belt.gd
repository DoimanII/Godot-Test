extends Area2D

@export var obj_manager_path: Node2D

@export var speed: float = 50.0
@export var move_to_point: Marker2D

func _on_body_entered(body: Node2D) -> void:
	obj_manager_path.object_dictionary[body]['next_target'] = move_to_point.global_position
	obj_manager_path.object_dictionary[body]['speed'] = speed
