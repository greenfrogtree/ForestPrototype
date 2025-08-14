extends Node2D
@export var noise: FastNoiseLite
@export var objects: Array[object_data]
@export var ranges: Array[range_data]
@export var player: CharacterBody2D
@export var object_root: Node2D
@export var chunk_size: int
@export var grid_size: int
@export var chunk_gen_radius: int
@export var chunk_load_radius: int
@export var debug_text: RichTextLabel
@export var noise_factor: float
@onready var grid_num = floor(chunk_size/grid_size)
var generated_points = []
var cur_chunk: Vector2
var old_chunk: Vector2
var chunk_list: Dictionary[Vector2, chunk_info]

enum object_types {TREE, INTERACTABLE, DECORATIVE, NULL}
var object_templates = {
	object_types.TREE: preload("uid://c3qq7kqaryq71"),
	object_types.INTERACTABLE: preload("uid://hfenpdxa8vc6"), 
	object_types.DECORATIVE: preload("uid://dnkp4hkoptjki"), #add decorative template
	object_types.NULL: null
}

class chunk_info:
	var grid_data: Array
	var generated: bool
	var loaded: bool
	var visited: bool
	func _init(new_generated: bool, new_visited: bool, grid_num: int):
		generated= new_generated
		visited = new_visited
		for i in range(grid_num):
			grid_data.append([])
			for j in range(grid_num):
				grid_data[i].append(null)
var rng = RandomNumberGenerator.new()
func _ready()-> void:
	pass
	#print(objects)
	#print(grid_num)
func _process(delta) -> void:
	pass
	cur_chunk = Vector2(floor(player.global_position.x/chunk_size), floor(player.global_position.y/chunk_size))
	debug_text.text = str(cur_chunk)
	if cur_chunk == old_chunk:
		return
	if cur_chunk not in chunk_list:
		print(str(cur_chunk) + str("added to chunk list"))
		generate_chunk(cur_chunk)
	if not chunk_list[cur_chunk].loaded:
		load_chunk(cur_chunk)
	if not chunk_list[cur_chunk].visited:
		chunk_list[cur_chunk].visited = true
		for i in range(-chunk_gen_radius, chunk_gen_radius+1):
			for j in range(-chunk_gen_radius, chunk_gen_radius+1):
				var target_chunk:= Vector2(cur_chunk.x+i, cur_chunk.y+j)
				if target_chunk not in chunk_list:
					generate_chunk(target_chunk)
		for i in range(-chunk_load_radius, chunk_load_radius+1):
			for j in range(-chunk_load_radius, chunk_load_radius+1):
				var target_chunk:= Vector2(cur_chunk.x+i, cur_chunk.y+j)
				if not chunk_list[target_chunk].loaded:
					load_chunk(target_chunk)
	old_chunk = cur_chunk
	

func spawn(new_position: Vector2, template, info: Resource):
	pass
	if template == null:
		return
	var new_obj = template.instantiate()
	new_obj.push_info(info)
	new_obj.global_position = new_position
	object_root.add_child(new_obj)
	#print("object spawned at:"+str(new_position))
	
func load_chunk(chunk):
	print("loading chunk:" + str(chunk))
	var corner = chunk* chunk_size
	var x = corner.x
	var y = corner.y
	print('corner'+ str(corner))
	print('corner noise value:'+ str(noise.get_noise_2d(x*noise_factor, y*noise_factor)))
	for i in range(grid_num):
		y = corner.y + grid_size*i
		for g in range(grid_num):
			if chunk_list[chunk].grid_data[i][g] != null:
				x= corner.x + grid_size*g
				var object = objects[chunk_list[chunk].grid_data[i][g]] #referencing array of objects at the value taken from the data array
				var spawn_pos:= Vector2(x + rng.randi_range(-object.offset_range/2, object.offset_range/2), y + rng.randf_range(-object.offset_range/2, object.offset_range/2))
				#var spawn_pos:= Vector2(x,y)
				spawn(spawn_pos, object.get_template(), object.object_info)		
				
		
	chunk_list[chunk].loaded = true
		
func generate_chunk(chunk):
	print("generating chunk:" + str(chunk))
	if chunk_list.has(chunk):
		push_warning("trying to generate already listed chunk")
		return
	chunk_list[chunk]= chunk_info.new(true, false, grid_num)
	var corner = chunk* chunk_size
	var x = corner.x
	var y = corner.y
	for i in range(grid_num):
		for g in range(grid_num):
			if Vector2(x,y) in generated_points:
				pass
				#print("repeating" + str(Vector2(x,y)) + str(chunk))
			else:
				pass
				#print("appending" + str(Vector2(x,y)) + str(chunk))
			generated_points.append(Vector2(x,y))
			x= corner.x + grid_size*g
			if (player.global_position - Vector2(x,y)).length() >= 10:	
				pass
				
				for range_num in range(ranges.size()):
					#print(noise.get_noise_2d(x*noise_factor, y*noise_factor))
					if noise.get_noise_2d(x*noise_factor, y*noise_factor) <= ranges[range_num].max and noise.get_noise_2d(x*noise_factor,y*noise_factor) > ranges[range_num].min:
						var object_num
						object_num = ranges[range_num].get_object()-1
						if object_num == -1:
							break
						if objects[object_num].spawn_chance < 1.0:
							if rng.randf_range(0,1) < objects[object_num].spawn_chance:
								chunk_list[chunk].grid_data[i][g] = object_num
						else:
							chunk_list[chunk].grid_data[i][g] = object_num
						#store data to array
						break
					
		y = corner.y + grid_size*i
	
func player_in_chunk(chunk) -> bool:
	if cur_chunk == chunk:
		return true
	else: 
		return false
	
