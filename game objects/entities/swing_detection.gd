extends Node2D
@export var swing: Node2D
@export var collision: CollisionPolygon2D
signal breakable_entered
signal breakable_exited
func _ready()->void:
	collision.polygon = swing.collision.polygon
	pass
func _process(delta) ->void:
	rotation = swing.rotation
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("tree"):
		emit_signal("breakable_entered")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("tree"):
		print("tree_detected")
		emit_signal("breakable_exited")
	pass # Replace with function body.
