extends Node2D
 
@export var multiplier : float = 1.0
@export var radius: float = 80.0
@export var is_phase := false
 
var dragging := false
 
func _ready():
	add_to_group("modifiers")
 
func apply(value: float) -> float:
	value *= multiplier
 
	if is_phase:
		value = -value
 
	return value
 
func _input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if get_global_mouse_position().distance_to(global_position) < 40:
				dragging = true
		if not event.pressed:
			dragging = false
 
	if event is InputEventMouseMotion and dragging:
		global_position = global_position.lerp(get_global_mouse_position(), 0.2)
