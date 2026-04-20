extends Node2D
var rotation_speed := 0.1
func _process(delta):
	rotation += rotation_speed * delta
