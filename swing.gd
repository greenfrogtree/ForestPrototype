extends Node2D
@export var radius = 10
@export var angle = PI/2
@export var collision: CollisionPolygon2D
var theta = 0
var arc_points = 10
var cur_point = Vector2(0,0)
var points = []
signal object_hit(object)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	object_hit.connect(owner.attack_hit)
	points.append(Vector2(1,0))
	theta = 0 + (PI-angle/2)
	for i in range(arc_points):
		cur_point = Vector2(-cos(theta),sin(theta))*radius
		points.append(cur_point)
		theta += angle/(arc_points-1)
	collision.polygon = points
		
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func _physics_process(delta):
	pass
		

func _on_area_2d_mouse_entered():
	pass # Replace with function body.
	print("entered")


func _on_area_2d_body_entered(body):
	if body.is_in_group("tree"):
		emit_signal("object_hit",body)
	pass # Replace with function body.
