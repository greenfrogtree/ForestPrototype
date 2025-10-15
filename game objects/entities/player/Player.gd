extends CharacterBody2D
@export var speed = 200

@export var attack_cooldown = 2.0
@export var attack_duration = 0.1
@export var flip_duration = 0.05
@export var swing_hitbox: Node2D
@export var swing_detection: Node2D
@export var inventory_manager: InventoryManager
@export var animation : AnimatedSprite2D
@export var attack_size =1
@export var auto_attacking:= true
var attack_timer = 0
var attack_damage = Global.damage
var old_direction = "up"
var new_direction = ""
var angle: float
var trees_in_range := 0

var attacking := false
signal durability_lost(amount)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	swing_detection.breakable_entered.connect(new_tree_detected)
	swing_detection.breakable_exited.connect(tree_lost)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	new_direction = ""
	velocity= Vector2(0,0)
	if Input.is_action_pressed("up"):
		velocity.y += -1
	if Input.is_action_pressed("down"):
		velocity.y += 1
	if Input.is_action_pressed("left"):
		velocity.x += -1
	if Input.is_action_pressed("right"):
		velocity.x += 1
	animation.character_direction = velocity
	velocity = velocity.normalized()*speed
	if attack_timer <= 0 and !auto_attacking and Input.is_action_just_pressed("attack"):
		attacking = true
		animation.continue_attacking = true
		attack_timer = attack_cooldown
		swing()
	if attack_timer <= -0.5:
		attacking = false
		animation.continue_attacking = false
	if attack_timer <= 0 and auto_attacking and attacking:
		print("attempt attack")
		attack_timer = attack_cooldown
		if !swing_detection.check_for_trees():
			attacking = false
			animation.continue_attacking = false
			
		else:
			swing()
		#figure out why this isn't triggering?
		
		
	attack_timer -= delta
	
	if velocity != Vector2(0,0):
		angle = atan(velocity.y/velocity.x)
		if velocity.x <0:
			angle += PI
		swing_hitbox.rotation = angle
	move_and_slide()
func swing():
	swing_hitbox.collision.disabled = false
	animation.play_attack(attack_duration, rad_to_deg(angle), flip_duration)
	await get_tree().create_timer(attack_duration).timeout
	swing_hitbox.collision.disabled = true
	

#Ideas: Robot legs (double tap to idle-move), Speed boost, flame, explosion, bigger attack radius, more directions
func attack_hit(body):
	if body.is_in_group("tree"):
		body.get_parent().damage(attack_damage)
		Global.durability -= 1
		emit_signal("durability_lost",1)

		
	
	pass # Replace with function body.



func _on_area_2d_3_area_entered(area):
	pass # Replace with function body.
	if area.is_in_group("pickup"):
		area.object_root.taken = true


func _on_area_2d_3_area_exited(area):
	if area.is_in_group("pickup"):
		area.object_root.taken = false
	pass # Replace with function body.
func new_tree_detected():
	if auto_attacking:
		attacking = true
		animation.continue_attacking = true
func tree_lost():
	pass
	#does not work right now: trees that are killed are not properly tracked
