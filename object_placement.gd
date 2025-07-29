extends Node2D
@export var noise: FastNoiseLite
@export var objects: Array[object_data]
@export var player: CharacterBody2D
var rng = RandomNumberGenerator.new()
func _ready()-> void:
	pass

func _process(float) -> void:
	pass

func spawn(new_position, object, info):
	pass
	var new_obj = object.instantiate()
	new_obj.push_info(info)
	new_obj.global_position = new_position

func generate_chunk(corner,grid_length, grid_num, density):
	var x = corner.x
	var y = corner.y
	for i in range(grid_num):
		for g in range(grid_num):
			x= corner.x + grid_length*g
			if (player.global_position - Vector2(x,y)).length() >= 10:	
				spawn(Vector2(x,y),
		y += grid_length
