extends Area2D

@export var box_manager: BoxManager

func _on_body_entered(body: Node2D) -> void:
	
	box_manager.box_dictionary.erase(body)
	body.queue_free()
