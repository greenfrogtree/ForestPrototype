extends AnimatedSprite2D
var character_direction:Vector2
var old_direction: Vector2
@export var weapon: Node2D
var direction_dict= {Vector2(1,1): "downright", 
					Vector2(1,0): "right", 
					Vector2(0,1): "down", 
					Vector2(-1,1): "downleft", 
					Vector2(-1,0): "left",
					Vector2(-1,-1): "upleft",
					Vector2(0,-1): "up",
					Vector2(1,-1): "upright"}
enum state {WALKING, IDLE}
var cur_state
const IDLE_VECTOR = Vector2(0,0)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	print(cur_state)
	match cur_state:
		state.WALKING:
			if frame in [2,3,6,7]:
				weapon.position.y = -1
			else:
				weapon.position.y =0
		state.IDLE:
			if frame > 4 || frame ==0:
				weapon.position.y = -1
			else:
				weapon.position.y = 0
				
	if character_direction != old_direction:
		if character_direction.y == -1:
			weapon.show_behind_parent = true
		else: weapon.show_behind_parent = false
		
		if character_direction == IDLE_VECTOR:
			play(direction_dict[old_direction]+"idle")
			if old_direction.y == -1:
				weapon.show_behind_parent = true
			old_direction = character_direction
			cur_state = state.IDLE
			return
			
		cur_state = state.WALKING
		var current_frame = get_frame()
		var current_progress = get_frame_progress()
		play(direction_dict[character_direction])
		set_frame_and_progress(current_frame, current_progress)
	old_direction = character_direction
		
	
