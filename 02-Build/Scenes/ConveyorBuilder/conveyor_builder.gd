extends Area2D

var conveyor_node: PackedScene = preload("res://02-Build/Scenes/ConveyorBelt/ConveyorBelt.tscn")

@export var box_manager: BoxManager
@export var direction_to: Vector2 =  Vector2(1, 0)
@export var speed: float = 25.0
var can_build_new: bool = true


@onready var ray_cast_2d: RayCast2D = $RayCast2D

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == 1 and event.pressed:
			var conveyor_node_to_add: Area2D
			if can_build_new:
				conveyor_node_to_add = conveyor_node.instantiate()
				
				conveyor_node_to_add.global_position = global_position
				conveyor_node_to_add.box_manager = box_manager
				conveyor_node_to_add.direction_to = direction_to
				conveyor_node_to_add.speed = speed


				get_parent().get_node('Conveyors').add_child(conveyor_node_to_add)
		if event.button_index == 2 and event.pressed:
			if !can_build_new:
				for _conveyor in get_overlapping_areas():
					if _conveyor is ConveyorBelt:
						_conveyor.queue_free()
		if event.button_index == 3 and event.pressed:
			speed = 100.0
	
	if event is InputEventKey:
		if event.is_action_pressed('ui_left'):
			direction_to = Vector2(-1, 0)
			ray_cast_2d.rotation = deg_to_rad(90)
			
		if event.is_action_pressed('ui_right'):
			direction_to = Vector2(1, 0)
			ray_cast_2d.rotation = deg_to_rad(-90)
			
		if event.is_action_pressed('ui_up'):
			direction_to = Vector2(0, -1)
			ray_cast_2d.rotation = deg_to_rad(-180)
			
		if event.is_action_pressed('ui_down'):
			direction_to = Vector2(0, 1)
			ray_cast_2d.rotation = deg_to_rad(360)


func coord_func(x, tile_size) -> int:
	return (x - int(x)%tile_size) + tile_size/2

func _process(_delta: float) -> void:
	const TILE_SIZE: int = 64
	
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()
	var coor:Vector2 =Vector2(coord_func(mouse_pos.x, TILE_SIZE), coord_func(mouse_pos.y, TILE_SIZE))

	global_position = coor
	if !get_overlapping_areas().is_empty():
		can_build_new = false
	else:
		can_build_new = true
