extends AnimatedSprite2D
var character_direction:Vector2 = Vector2(0,1)
var old_direction: Vector2 = Vector2(0,1)
var weapon_angle = 30
@export var legs: AnimatedSprite2D
@export var weapon: Node2D
@export var weapon_renderer:TextureRect
var direction_dict= {
	Vector2(1,1): "downright",
	Vector2(1,0): "right",
	Vector2(0,1): "down",
	Vector2(-1,1): "downleft",
	Vector2(-1,0): "left",
	Vector2(-1,-1): "upleft",
	Vector2(0,-1): "up",
	Vector2(1,-1): "upright"}
var weapon_dict = {
	Vector2(1,1): weapon_data.new(-20, false,false),
	Vector2(1,0): weapon_data.new(-46, false, false),
	Vector2(0,1): weapon_data.new(30, false, false),
	Vector2(-1,1): weapon_data.new(40, false, false),
	Vector2(-1,0): weapon_data.new(60, false, false),
	Vector2(-1,-1): weapon_data.new(130, false, false),
	Vector2(0,-1): weapon_data.new(210, false, false),
	Vector2(1,-1): weapon_data.new(220, false, false),
	Vector2(0,0): weapon_data.new(0,false,false)
}
var continue_attacking:= false

class weapon_data:
	var angle
	var horizontal
	var vertical
	func _init(angle1, horizontal1: bool, vertical1: bool):
		angle = angle1
		horizontal = horizontal1
		vertical = vertical1
		
		

enum state {WALKING, IDLE}
var cur_state
var pre_idle_direction
enum direction {LEFT, RIGHT}
var now_facing
enum weapon_state {NONE, ATTACKED_1, ATTACKED_2}
var cur_weapon_state = weapon_state.NONE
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
	if !continue_attacking:
		set_to_holding()
			
	pass
	weapon_bob()
	
	if character_direction != old_direction:	
		if character_direction.x ==-1:
			now_facing = direction.LEFT
		elif character_direction.x ==1:
			now_facing = direction.RIGHT
		if now_facing != was_facing:
			pass
			#weapon.flip_h = !weapon.flip_h
		was_facing = now_facing
		if character_direction.y == -1:
			weapon_renderer.show_behind_parent = true
		else: weapon_renderer.show_behind_parent = false
		
		if character_direction == IDLE_VECTOR:
			pre_idle_direction = old_direction
			play(direction_dict[old_direction]+"idle")
			legs.play(direction_dict[old_direction]+"idle")
			if old_direction.y == -1:
				weapon_renderer.show_behind_parent = true
			old_direction = character_direction
			cur_state = state.IDLE
			update_to_class(weapon_dict[pre_idle_direction])
			return
			
		cur_state = state.WALKING
		var current_frame = get_frame()
		var current_progress = get_frame_progress()
		play(direction_dict[character_direction])
		legs.play(direction_dict[character_direction])
		set_frame_and_progress(current_frame, current_progress)
		update_to_class(weapon_dict[character_direction])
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
func play_attack(length: float, angle: float, flip_time):
	print("attack_anim")
	var angle_3 = angle + 90 + 2*weapon_angle
	var angle_4 = angle - 90 + 2*weapon_angle
	attacking = true
	match cur_weapon_state:
		weapon_state.NONE:	
			swing(length, angle,false, flip_time)
		weapon_state.ATTACKED_1:
			swing(length, angle,false, flip_time)
		weapon_state.ATTACKED_2:
			swing(length, angle, true, flip_time)
	
	if !continue_attacking:
		cur_weapon_state = weapon_state.NONE
		if cur_state == state.IDLE:
			update_to_class(weapon_dict[pre_idle_direction])
		else:
			update_to_class(weapon_dict[old_direction])
	attacking= false
func update_to_class(info: weapon_data):
	weapon.rotation_degrees = info.angle - weapon_angle
	weapon.flip_h = info.horizontal
	weapon.flip_v = info.vertical
func swing(length, angle, flipped: bool, flip_time: float):
	var angle_1 = angle - 90 - weapon_angle
	var angle_2 = angle + 90 - weapon_angle
	weapon.flip_h = false
	weapon.flip_v = false
	if flipped:
		weapon.flip_v = true
		angle_1 = angle + 90 + weapon_angle
		angle_2 = angle - 90 +weapon_angle
	weapon.rotation_degrees = angle_1
	if flipped:
		cur_weapon_state =weapon_state.ATTACKED_1
	else:
		cur_weapon_state = weapon_state.ATTACKED_2
	await get_tree().create_timer(flip_time).timeout
	weapon.visible = false
	await get_tree().create_timer(length).timeout
	weapon.visible = true
	weapon.rotation_degrees = angle_2
	await get_tree().create_timer(flip_time).timeout
func set_to_holding():
	cur_weapon_state = weapon_state.NONE
	if cur_state == state.IDLE:
		update_to_class(weapon_dict[pre_idle_direction])
	else:
		update_to_class(weapon_dict[old_direction])
