extends Area3D

@export var box_manager: BoxManager3D
@export var speed: float = 1.0
var direction_to: Vector3 = Vector3(0, 0, 1)

const DIRECTION_DICT: Dictionary = {
	0: [0, 0, -1],
	90: [-1, 0, 0],
	180: [0, 0, 1],
	-90: [1, 0, 0]
}

func _ready() -> void:
	var y_angle: int = roundi(rad_to_deg(rotation.y))
	direction_to = Vector3(DIRECTION_DICT[y_angle][0],  DIRECTION_DICT[y_angle][1],  DIRECTION_DICT[y_angle][2])

func _on_body_entered(body: Node3D) -> void:
	box_manager.box_dictionary[body]['move_to'] = global_position
	box_manager.box_dictionary[body]['speed'] = speed
	box_manager.box_dictionary[body]['direction'] = direction_to
