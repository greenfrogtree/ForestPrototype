extends Node2D
var health = 100
var item = preload("res://Item.tscn")

@export var health_bar: ProgressBar
# Called when the node enters the scene tree for the first time.
func _ready():
	health_bar.max_value = health
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func damage(amount):
	health_bar.visible = true
	health -= amount
	health_bar.value = health
	if health <= 0:
		die()
func die():
	var new_item = item.instantiate()
	new_item.global_position = self.global_position
	get_tree().get_root().add_child(new_item)
	queue_free()
	
	
