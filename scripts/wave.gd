extends Node2D
 
@onready var line := $Line2D
 
var receiver = null
var amplitude := 10.0
var phase_sign := 1.0
var frequency := 2.0
var speed := 4.0
var time := 0.0
var is_active = false
var target_amplitude := 0.0

func _process(delta):
	if not is_active or receiver == null:
		line.clear_points()
		return
 
	time += delta
	amplitude = lerp(amplitude, target_amplitude, delta * 5.0)
	draw_wave()
 
func draw_wave():
	var points := PackedVector2Array()
 
	var start = global_position
	var end = receiver.global_position
 
	var dir = end - start
	var length = dir.length()
	if length == 0:
		return
 
	var normal = dir.normalized().orthogonal()
	var step := 8
 
	for i in range(0, int(length), step):
		var t = float(i) / length
		var pos = start.lerp(end, t)
		var w = sin((t * frequency * TAU) + time * speed) * phase_sign
		pos += normal * w * amplitude
		pos.x = round(pos.x)
		pos.y = round(pos.y)
		points.append(to_local(pos))
	line.points = points
 
