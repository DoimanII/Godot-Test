extends Area2D


@export var obj_manager_path: Node2D

func _on_body_entered(body: Node2D) -> void:
	obj_manager_path.coins += 1
	obj_manager_path.object_dictionary.erase(body)
	body.queue_free()
