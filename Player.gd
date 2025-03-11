extends CharacterBody2D
@export var speed = 100
@export var attack: Area2D
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	velocity= Vector2(0,0)
	if Input.is_action_pressed("up"):
		velocity.y = -1*speed
	if Input.is_action_pressed("down"):
		velocity.y = 1*speed
	if Input.is_action_pressed("left"):
		velocity.x = -1*speed
	if Input.is_action_pressed("right"):
		velocity.x = speed
	velocity = velocity.normalized()*speed
	move_and_slide()
func attack(size, damage):
	

#Ideas: Robot legs (double tap to idle-move), Speed boost, flame, explosion, bigger attack radius, more directions
