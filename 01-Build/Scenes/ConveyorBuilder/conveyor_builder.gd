extends Node2D

var conveyor_node: PackedScene = preload("res://01-Build/Scenes/conveyor belt/conveyor_belt.tscn")

@onready var cheker: Area2D = $Area2D
@export var object_manager: Node2D


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == 1 and event.pressed:
			var mouse_pos: Vector2 = get_viewport().get_mouse_position()
			var conveyor_node_to_add: Area2D
			
			global_position = mouse_pos
			
			if cheker.get_overlapping_areas().is_empty():
				conveyor_node_to_add = conveyor_node.instantiate()
				conveyor_node_to_add.global_position = mouse_pos
				get_parent().add_child(conveyor_node_to_add)
			else:
				return
				#print('not ok')
