extends Area3D


@export var box_manager: BoxManager3D

func _on_body_entered(body: Node3D) -> void:
	box_manager.box_dictionary.erase(body)
	body.queue_free()
