extends Node3D

var box_node: PackedScene = preload("res://02-Buid(3D)/Box/Box.tscn")

@export var box_manager: BoxManager3D
@export var is_work: bool = true
@export var time_for_spawn: float = 2.0

@export var speed: float = 1.0
@onready var timer: Timer = $Timer

var direction_to: Vector3 = Vector3(1, 0, 0)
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
	#var mesh_node = new_object.get_node("MeshInstance3D") as MeshInstance3D
	#var mat = mesh_node.get_active_material(0) as StandardMaterial3D
	var data_to_manager: Dictionary
	
	data_to_manager['node'] = new_object
	data_to_manager['move_to'] = null
	data_to_manager['direction'] = direction_to
	data_to_manager['speed'] = speed
	#data_to_manager['color'] = Color.BROWN
	
	new_object.position = position
	#mat.set("albedo_color", data_to_manager['color'])
	
	box_manager.box_dictionary[new_object] = data_to_manager
	box_manager.add_child(new_object)
