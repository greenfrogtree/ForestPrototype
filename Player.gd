extends CharacterBody2D
@export var speed = 200
@export var attack: Area2D
@export var attack_cooldown = 2
var attack_timer = attack_cooldown
@export var attack_size =1
var attack_damage = Global.damage
var old_direction = "up"
var new_direction = ""
signal durability_lost(amount)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	new_direction = ""
	velocity= Vector2(0,0)
	if Input.is_action_pressed("up"):
		velocity.y = -1*speed
		new_direction += "up"
		$Area2D.rotation = atan(velocity.y/velocity.x)
	if Input.is_action_pressed("down"):
		velocity.y = 1*speed
		new_direction += "down"
		$Area2D.rotation = atan(velocity.y/velocity.x)
	if Input.is_action_pressed("left"):
		velocity.x = -1*speed
		new_direction += "left"
		$Area2D.rotation = atan(velocity.y/velocity.x) +PI
	if Input.is_action_pressed("right"):
		velocity.x = speed
		new_direction += "right"
		$Area2D.rotation = atan(velocity.y/velocity.x)
	if new_direction != old_direction:
		$Icon.play(new_direction)
	velocity = velocity.normalized()*speed
	old_direction = new_direction
	if attack_timer <= 0:
		attack_timer = attack_cooldown
		swing()
	attack_timer -= delta
	move_and_slide()
func swing():
	attack.get_child(1).disabled = false
	$Area2D/Icon2.visible= true
	await get_tree().create_timer(0.1).timeout
	attack.get_child(1).disabled = true
	$Area2D/Icon2.visible= false
	

#Ideas: Robot legs (double tap to idle-move), Speed boost, flame, explosion, bigger attack radius, more directions


func _on_area_2d_body_entered(body):
	if body.is_in_group("tree"):
		body.get_parent().damage(attack_damage)
		Global.durability -= 1
		emit_signal("durability_lost",1)
		
	
	pass # Replace with function body.



func _on_area_2d_3_area_entered(area):
	pass # Replace with function body.
	if area.is_in_group("pickup"):
		print("pickup")
		area.object_root.die()
