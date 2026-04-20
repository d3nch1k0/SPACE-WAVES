extends Node

@onready var planet = $Source/Planet
@onready var station = $Source/Station
@onready var earth = $Receiver/Earth
@onready var wave = $Wave
@onready var run_button = $run_wave
@onready var source = $Source
@onready var receiver = $Receiver
@onready var slot1 = $Inventory/Slot1
@onready var slot2 = $Inventory/Slot2
@onready var slot3 = $Inventory/Slot3
@onready var dim = $CanvasLayer2/Dim
@onready var modifier = $Modifier/Sprite2D
@onready var win_text = $CanvasLayer2/WinLabel
@onready var win_button = $CanvasLayer2/WinButton
@onready var source_label = $CanvasLayer/Panel/Source_label
@onready var signal_label = $CanvasLayer/Panel/Signal_label
@onready var target_label = $CanvasLayer/Panel/Target_label
@export var source_power := 100.0
@export var target_min := 20.0
@export var target_max := 70.0

var signal_strength = 0.0
var is_wave_active = false
var is_won = false
var is_active = false
var step := 0



func _ready() -> void:
	dim.color.a = 0.0
	win_text.visible = false
	win_button.visible = false

	run_button.pressed.connect(_on_run_pressed)
	win_button.pressed.connect(_on_win_pressed)
func _on_win_pressed():
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
func _process(delta):
	if not is_wave_active:
		signal_strength = 0.0
		for s in get_tree().get_nodes_in_group("sources"):
			var src = s as SignalSource
			if src != null:
				src.wave.is_active = false
				src.wave.target_amplitude = 0.0
		update_ui()
		return
	var modifiers = get_tree().get_nodes_in_group("modifiers")
	if not wave.is_active:
		signal_strength = 0.0
		update_ui()
		return
	var start = source.global_position
	var end = receiver.global_position
	var signal_ := source_power
	modifiers.sort_custom(func(a,b):
		return source.global_position.distance_to(a.global_position) < source.global_position.distance_to(b.global_position))
		
	for obj in modifiers:
		var dist = distance_to_segment(obj.global_position, start, end)
		if  dist < obj.radius:
			signal_ *= obj.multiplier
	var distance = start.distance_to(end)
	signal_ *= 1.0 / (1.0 + distance / 200.0)
	signal_strength = signal_
	wave.amplitude = signal_strength * 0.2
	check_win()
	update_ui()
func update_ui():
	source_label.text = "Source:" + str(int(source_power))
	signal_label.text = "Signal:" + str(int(signal_strength))	
	target_label.text = "Target:" + str(int(target_min)) + "-" + str(int(target_max))	
func check_win():
	if is_won:
		return
	if signal_strength >= target_min and signal_strength <= target_max:
		win()
		
func win():
	is_won = true
	await get_tree().create_timer(1).timeout
	wave.is_active = false
	show_win_screen()
func show_win_screen():
	win_text.visible = true
	win_button.visible = true
	var tween = create_tween()
	tween.tween_property(dim, "color:a", 0.7, 0.5)
	tween.parallel().tween_property(win_text, "modulate:a", 1.0, 0.5)
	tween.parallel().tween_property(win_button, "modulate:a", 1.0, 0.5)
func _on_run_pressed():
	wave.is_active = !wave.is_active
	wave.visible = wave.is_active

func distance_to_segment(point, a, b):
	var ab = b - a
	var t = ((point - a).dot(ab) / ab.length_squared())
	t = clamp(t, 0.0, 1.0)
	var closest = a + ab * t
	return point.distance_to(closest)
