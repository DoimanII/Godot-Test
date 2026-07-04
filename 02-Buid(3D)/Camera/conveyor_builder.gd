extends Node3D

@onready var area_3d: Area3D = $Area3D

@onready var red_plate: MeshInstance3D = $RedPlate
@onready var green_plate: MeshInstance3D = $GreenPlate
@onready var direction_arrow: MeshInstance3D = $Direction_arrow

var conveyor_node: PackedScene = preload("res://02-Buid(3D)/Building/ConveyorBelt/Conveyor Belt.tscn")

@export var box_manager: BoxManager3D
@export var speed: float = 1.0

var can_build_new: bool = true
var overlapping_areas: Array
var camera_pivot_rotation_y: float
var angle: int

func _on_camera_pivot_got_grid_pos(pos: Vector3) -> void:
	global_position = pos

func _on_camera_pivot_got_pivot_rotation(rotation_y: float) -> void:
	camera_pivot_rotation_y = rotation_y
	
	#var normalized_angle: int = (int(camera_pivot_rotation_y) % 360 + 360) % 360
	#var shifted_angle: int = (normalized_angle + 45) % 360
	#print(normalized_angle, shifted_angle)

func _process(_delta: float) -> void:
	overlapping_areas = area_3d.get_overlapping_areas()
	
	if overlapping_areas.is_empty():
		green_plate.show()
		red_plate.hide()
		can_build_new = true
	else:
		green_plate.hide()
		red_plate.show()
		can_build_new = false
		
	
	if can_build_new and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var conveyor_node_to_add = conveyor_node.instantiate()
		
		conveyor_node_to_add.global_transform = global_transform
		conveyor_node_to_add.box_manager = box_manager
		conveyor_node_to_add.rotation.y = deg_to_rad(angle)
		conveyor_node_to_add.speed = speed

		get_parent().get_parent().get_node('Conveyors').add_child(conveyor_node_to_add)
		
	if !can_build_new and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		for area in overlapping_areas:
			area.queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_left'):
		direction_arrow.rotation.y = deg_to_rad(90-90)

	if event.is_action_pressed('ui_right'):
		direction_arrow.rotation.y = deg_to_rad(-90-90)
		
	if event.is_action_pressed('ui_up'):
		direction_arrow.rotation.y = deg_to_rad(0-90)
		
	if event.is_action_pressed('ui_down'):
		direction_arrow.rotation.y = deg_to_rad(180-90)
		
	angle = roundi(rad_to_deg(direction_arrow.rotation.y)) + 90
