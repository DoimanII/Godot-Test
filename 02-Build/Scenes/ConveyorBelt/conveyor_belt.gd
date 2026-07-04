extends Area2D
class_name ConveyorBelt

@export var box_manager: BoxManager
@export var speed: float = 50.0
@export var direction_to: Vector2 = Vector2(0, 1)

func _on_body_entered(body: Node2D) -> void:
	box_manager.box_dictionary[body]['move_to'] = global_position
	box_manager.box_dictionary[body]['speed'] = speed
	box_manager.box_dictionary[body]['direction'] = direction_to
