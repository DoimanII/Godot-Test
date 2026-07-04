extends Node


var object_dictionary: Dictionary
var coins: int = 0

func _physics_process(delta: float) -> void:
	for obj_name in object_dictionary:
		var obj_path = object_dictionary[obj_name]
		var target: Vector2 = obj_path['move_to']
		
		obj_path['node'].position = obj_path['node'].position.move_toward(target, obj_path['speed'] * delta)
		if obj_path['node'].position.distance_to(obj_path['move_to']) <= 0.1:
			obj_path['move_to'] = obj_path['next_target']
