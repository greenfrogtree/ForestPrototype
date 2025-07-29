extends Resource
class_name object_data
@export var object_type: object_types
enum object_types {TREE, INTERACTABLE, DECORATIVE}
@export var object_info: Resource
@export var min: float
@export var max: float

func _init(new_object_type, new_object_info, new_min, new_max)->void:
	object_type = new_object_type
	object_info = new_object_info
	min = new_min
	max = new_max
