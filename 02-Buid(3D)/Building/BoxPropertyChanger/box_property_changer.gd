extends Area3D

@export var box_manager: BoxManager3D
@export var speed: float = 1.0
@export var color: Color


func _on_body_entered(body: Node3D) -> void:
	box_manager.box_dictionary[body]['move_to'] = global_position
	box_manager.box_dictionary[body]['speed'] = speed
	box_manager.box_dictionary[body]['color'] = color
	
	var mesh_node = body.get_node("Color_mesh") as MeshInstance3D
	var mat = mesh_node.get_active_material(0) as StandardMaterial3D
	mat.set("albedo_color", color)
