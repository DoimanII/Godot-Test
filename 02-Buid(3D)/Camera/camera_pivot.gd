extends Node3D

signal got_grid_pos(pos: Vector3)
signal got_pivot_rotation(rotation_y: float)

@export var mouse_sensitivity: float = 0.005
var is_rotating: bool = false

var zoom: float = 75.0
var max_zoom: float = 80.0
var min_zoom: float = 50.0
var zoom_step: float = 5.0

@onready var camera_3d: Camera3D = $Pivot/Camera3D


const RAY_LENGHT: float = 1000.0
const TILE_SIZE = 1.0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		#Mouse Button Input
		if event.button_index == MOUSE_BUTTON_MIDDLE:
			is_rotating = event.is_pressed()
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if is_rotating else Input.MOUSE_MODE_VISIBLE
		
		
		#Mouse Wheel Input (Zoom)
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom -= zoom_step if zoom > min_zoom else 0.0
			camera_3d.fov = zoom
			
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom += zoom_step if zoom < max_zoom else 0.0
			camera_3d.fov = zoom
	
	#Mouse Motion (get grid pos)
	if event is InputEventMouseMotion:
		var result: Dictionary = _get_mouse_from3D()
		if result and not is_rotating:
			var _ray_pos: Vector3 = result['position']
			var _collider: CollisionObject3D = result['collider']
			got_grid_pos.emit(_snap_to_grid(_ray_pos))

		if is_rotating:
			rotate_y(-event.relative.x * mouse_sensitivity)
			got_pivot_rotation.emit(rotation.y)
		

func _get_mouse_from3D() -> Dictionary:
	var _mouse_pos: Vector2 = get_viewport().get_mouse_position()
	var _from: Vector3 = camera_3d.project_ray_origin(_mouse_pos)
	var _to: Vector3 = _from + camera_3d.project_ray_normal(_mouse_pos) * RAY_LENGHT
	var _space: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var _ray_query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.new()
	var _raycast_result:Dictionary
	
	_ray_query.from = _from
	_ray_query.to = _to
	_ray_query.collide_with_bodies = true
	_raycast_result = _space.intersect_ray(_ray_query)
	return _raycast_result

func _snap_to_grid(position_to_snapp: Vector3) -> Vector3:
	var snapped_pos:Vector3
	
	snapped_pos.x = (floor(position_to_snapp.x / TILE_SIZE) * TILE_SIZE) + TILE_SIZE/2
	snapped_pos.z = (floor(position_to_snapp.z / TILE_SIZE) * TILE_SIZE) + TILE_SIZE/2
	
	return snapped_pos
