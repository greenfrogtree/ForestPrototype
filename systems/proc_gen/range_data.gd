class_name range_data
extends Resource

var rng = RandomNumberGenerator.new()
enum object_types {TREE, INTERACTABLE, DECORATIVE, NULL}
enum items{EMPTY,SLOT0,SLOT1,SLOT2,SLOT3,SLOT4,SLOT5}
@export var objects: Array[items]
@export var percentages: Array[float]
@export var min: float
@export var max: float

func _init()->void:
	for i in range(len(percentages)):
		if i!=0:
			percentages[i] += percentages[i-1]

func get_object():
	var num = rng.randf_range(0,1)
	for i in range(len(percentages)):
		if i >= len(percentages)-1:
			return objects[i]
		if num >= percentages[i] and num <= percentages[i+1]:
			return objects[i]
