extends AnimatedSprite2D
var character_direction:Vector2
var old_direction: Vector2
var weapon_angle = 30
@export var legs: AnimatedSprite2D
@export var weapon: Node2D
@export var weapon_renderer:TextureRect
var direction_dict= {Vector2(1,1): "downright", 
					Vector2(1,0): "right", 
					Vector2(0,1): "down", 
					Vector2(-1,1): "downleft", 
					Vector2(-1,0): "left",
					Vector2(-1,-1): "upleft",
					Vector2(0,-1): "up",
					Vector2(1,-1): "upright"}

var weapon_dict  = {
	
	
}
enum state {WALKING, IDLE}
var cur_state
enum direction {LEFT, RIGHT}
var now_facing
var was_facing
var default_y := 0
var attacking := false
const IDLE_VECTOR = Vector2(0,0)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	default_y = weapon.position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if attacking:
		return
	pass
	print(cur_state)
	weapon_bob()
	
	if character_direction != old_direction:	
		if character_direction.x ==-1:
			now_facing = direction.LEFT
		elif character_direction.x ==1:
			now_facing = direction.RIGHT
		if now_facing != was_facing:
			weapon.flip_h = !weapon.flip_h
		was_facing = now_facing
		if character_direction.y == -1:
			weapon_renderer.show_behind_parent = true
		else: weapon_renderer.show_behind_parent = false
		
		if character_direction == IDLE_VECTOR:
			play(direction_dict[old_direction]+"idle")
			legs.play(direction_dict[old_direction]+"idle")
			if old_direction.y == -1:
				weapon_renderer.show_behind_parent = true
			old_direction = character_direction
			cur_state = state.IDLE
			return
			
		cur_state = state.WALKING
		var current_frame = get_frame()
		var current_progress = get_frame_progress()
		play(direction_dict[character_direction])
		legs.play(direction_dict[character_direction])
		set_frame_and_progress(current_frame, current_progress)
	old_direction = character_direction
func weapon_bob()->void:
	match cur_state:
		state.WALKING:
			if frame in [2,3,6,7]:
				weapon.position.y = default_y-1
			else:
				weapon.position.y =default_y
		state.IDLE:
			if frame > 4 || frame ==0:
				weapon.position.y = default_y-1
			else:
				weapon.position.y =default_y
func play_attack(length: float, angle: float):
	var angle_1 = angle - 90 - weapon_angle
	var angle_2 = angle + 90 - weapon_angle
	attacking = true
	weapon.flip_h = false
	weapon.flip_v = false
	weapon.rotation_degrees = angle_1
	await get_tree().create_timer(0.2).timeout
	weapon.visible = false
	await get_tree().create_timer(length).timeout
	weapon.visible = true
	weapon.rotation_degrees = angle_2
	await get_tree().create_timer(0.2).timeout
	weapon.flip_v = false
	
	attacking= false
	
