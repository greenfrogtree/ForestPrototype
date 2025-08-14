extends Node2D
var health = 100
var item = preload("uid://by5cr47y56030")
@export var tree_info: tree_resource
@export var health_bar: ProgressBar
@export var sprite: Sprite2D
@export var collision: CollisionShape2D
@export var body: StaticBody2D
var dead = false
var rng = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func damage(amount):
	if dead:
		return
	health_bar.visible = true
	health -= amount
	health_bar.value = health
	if health <= 0:
		die()
func die():
	dead = true
	body.remove_from_group("tree")
	sprite.texture = tree_info.dead_sprite
	sprite.position.y = -sprite.texture.get_height()/2
	collision.set_deferred("disabled",true)
	health_bar.visible = false
	for i in range(tree_info.drops.size()):
		var item = tree_info.drops[i]
		var items_range = tree_info.drops_ranges[i]
		for g in range(rng.randi_range(items_range.x,items_range.y)):
			spawn_item(self.global_position + Vector2(rng.randf_range(-10,10), rng.randf_range(-10,10)), item)

func spawn_item(location, resource):
	var new_item = item.instantiate()
	new_item.item_info = resource
	new_item.global_position = location
	get_tree().get_root().add_child(new_item)

func push_info(info):
	tree_info = info
	health = tree_info.health
	sprite.texture = tree_info.sprite
	collision.shape.radius = tree_info.hitbox_radius
	health_bar.max_value = health
	sprite.position.y = -sprite.texture.get_height()/2
	
	
