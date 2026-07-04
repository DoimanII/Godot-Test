extends Node2D
class_name BoxManager

var box_dictionary: Dictionary = {}

@export var box_spawn_limit: int = 300

# Node: {

#'node': ...,  - Нода 
#'direction': [0, 0], - Направление движения ОТ конвейера
# 'move_to': [0, 0], - Для перемещния к центру конвейера
# speed: 0.0 - Скорость движения

#}

func _ready() -> void:
	for _child in get_children():
		box_dictionary[_child] = {'node': _child, 'direction': [1, 0], 'move_to': null, 'speed': 25.0}

func _physics_process(delta: float) -> void:
	for obj_name in box_dictionary:
		var obj_path = box_dictionary[obj_name]
		var center_conveyer_pos = obj_path['move_to']
		var speed: float = obj_path['speed']
		var dir: Vector2 = Vector2(obj_path['direction'][0], obj_path['direction'][1])
		
		if center_conveyer_pos:
			obj_path['node'].position = obj_path['node'].position.move_toward(center_conveyer_pos, obj_path['speed'] * delta)
			if obj_path['node'].position.distance_to(obj_path['move_to']) <= 0.1:
					obj_path['move_to'] = null

		else:
			obj_path['node'].global_position += dir * speed * delta
