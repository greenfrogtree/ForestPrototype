extends Node2D
var tree = preload("res://tree.tscn")

var rng = RandomNumberGenerator.new()
@export var player: CharacterBody2D
@export var objectsroot: Node2D
@export var textbar1: RichTextLabel
@export var durability_bar: ProgressBar
var costs = [5,5,5,5]
var chunks = []
var cur_chunk
var past_chunk
var generic_item = preload("res://Item.tscn")
# Called when the node enters the scene tree for the first time.
func _ready():
	durability_bar.max_value = Global.max_durability
	durability_bar.value = Global.durability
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
	if Input.is_key_label_pressed(KEY_0):
		var newitem = generic_item.instantiate()
		newitem.global_position = $objectsroot/Player2.global_position + Vector2(100,100)
		add_child(newitem)
		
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
		y += grid_length
		


func _on_button_pressed():
	if Global.wood1 >= costs[0]:
		Global.wood1-=costs[0]
		costs[0]*=2
		$objectsroot/Player/Area2D.scale *=1.3
		$CanvasLayer/VBoxContainer/Button.text = "Axe Size: " + str(costs[0])+ " wood"

	pass # Replace with function body.


func _on_button_2_pressed():
	if Global.wood1 >= costs[1]:
		Global.wood1 -= costs[1]
		costs[1]*=2
		$objectsroot/Player.attack_cooldown *= 0.8
		$CanvasLayer/VBoxContainer/Button2.text = "Axe Speed: " + str(costs[1])+ " wood"

	pass # Replace with function body.


func _on_button_3_pressed():
	if Global.wood1 >= costs[2]:
		Global.wood1 -= costs[2]
		costs[2]*=2
		$objectsroot/Player.speed *= 1.2
		$CanvasLayer/VBoxContainer/Button3.text = "Player Speed: " + str(costs[2])+ " wood"


	pass # Replace with function body.


func _on_button_4_pressed():
	if Global.wood1 >= costs[3]:
		Global.wood1 -= costs[3]
		costs[3]*=4
		$objectsroot/Player.attack_damage *=2
		$CanvasLayer/VBoxContainer/Button4.text = "Damage: " +str(costs[3]) + " wood"
	pass # Replace with function body.


func _on_player_durability_lost(amount):
	durability_bar.value -= amount
	if durability_bar.value <= 0:
		end_scene()
	pass # Replace with function body.
func end_scene():
	get_tree().change_scene_to_file("res://MainScreen.tscn")


func _on_area_2d_3_area_entered(area):
	pass # Replace with function body.
