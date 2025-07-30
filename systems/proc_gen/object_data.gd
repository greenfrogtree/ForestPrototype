class_name object_data
extends Resource
@export var object_type: object_types
enum object_types {TREE, INTERACTABLE, DECORATIVE, NULL}
@export var object_info: Resource
@export var min: float
@export var max: float
@export var offset_range: float
@export var spawn_chance: float

var object_templates = {
	object_types.TREE: preload("uid://c3qq7kqaryq71"),
	object_types.INTERACTABLE: preload("uid://hfenpdxa8vc6"), 
	object_types.DECORATIVE: preload("uid://dnkp4hkoptjki"), #add decorative template
	object_types.NULL: null
}
func get_template():
	return object_templates[object_type]
func set_info(new_object_type, new_object_info, new_min, new_max, new_offset_range, new_spawn_chance)->void:
	object_type = new_object_type
	object_info = new_object_info
	min = new_min
	max = new_max
	offset_range = new_offset_range
	spawn_chance = new_spawn_chance
	if spawn_chance > 1:
		spawn_chance = 1.0
	elif spawn_chance <0:
		spawn_chance = 0.0
