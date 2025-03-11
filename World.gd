extends Node2D
var tree = preload("res://tree.tscn")
var x  =-1000
var y = -1000
var rng = RandomNumberGenerator.new()
@export var player: CharacterBody2D
@export var objectsroot: Node2D
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	await get_tree().create_timer(2.0).timeout
	for i in range(100):
		pass
		for g in range(100):
			x= -1000 + 20*g
			if rng.randf_range(0,10) > 9.6 and (player.global_position - Vector2(x,y)).length() >= 200:	
				spawn(tree,Vector2(x,y))
		y += 20

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func spawn(object, position):
	var new = object.instantiate()
	new.position = position
	objectsroot.add_child(new)
