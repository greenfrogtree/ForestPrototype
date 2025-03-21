extends Node2D
var tree = preload("res://tree.tscn")

var rng = RandomNumberGenerator.new()
@export var player: CharacterBody2D
@export var objectsroot: Node2D
@export var textbar1: RichTextLabel
var chunks = []
var cur_chunk
var past_chunk
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	player.position = Vector2(100,100)
	for i in range(1000):
		chunks.append([])
		for j in range(1000):
			chunks[i].append(0)
	await get_tree().create_timer(0.2).timeout
	print("test")
	#generate_chunk(Vector2(-1000,-1000), 20, 100, 0.4)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	cur_chunk = Vector2(floor(player.global_position.x/1000)+500,floor(player.global_position.y/1000)+500)
	print(cur_chunk)
	if cur_chunk != past_chunk:
		for i in [-1,0,1]:	
			for j in [-1,0,1]:
				if chunks[cur_chunk.x+i][cur_chunk.y+j] == 0:
					generate_chunk(Vector2((cur_chunk.x-500+i)*1000,(cur_chunk.y-500+j)*1000), 20, 50, 0.4)		
					chunks[cur_chunk.x+i][cur_chunk.y+j] = 1
	past_chunk = cur_chunk
	pass
	$CanvasLayer/RichTextLabel.text = "Wood: " +str(Global.wood1)
	
func spawn(object, position):
	var new = object.instantiate()
	new.position = position
	objectsroot.add_child(new)
func generate_chunk(corner,grid_length, grid_num, density):
	var x = corner.x
	var y = corner.y
	for i in range(grid_num):
		for g in range(grid_num):
			x= corner.x + grid_length*g
			if rng.randf_range(0,10) >= (10.0-density) and (player.global_position - Vector2(x,y)).length() >= 200:	
				spawn(tree,Vector2(x,y))
				print(Vector2(x,y))
		y += grid_length
