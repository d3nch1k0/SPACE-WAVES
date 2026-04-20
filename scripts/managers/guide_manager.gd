extends Node
 
@onready var textline = $Guidline
@onready var button = $next
@onready var run_button = $run_wave
@onready var wave = $Wave
@onready var receiver = $Receiver
@onready var source = $Source
@onready var slot1 = $Inventory/Slot1 # AMP
@onready var slot2 = $Inventory/Slot2 # DAMP
@onready var slot3 = $Inventory/Slot3 # PHASE
@onready var denchik1 = $Modifier/Sprite2D1
@onready var denchik2 = $Modifier2/Sprite2D2
@onready var denchik3 = $Modifier3/Sprite2D3
@onready var dim = $CanvasLayer2/Dim
@onready var win_text = $CanvasLayer2/WinLabel
@onready var win_button = $CanvasLayer2/WinButton
 
@onready var source_label = $CanvasLayer/Panel/Source_label
@onready var signal_label = $CanvasLayer/Panel/Signal_label
@onready var target_label = $CanvasLayer/Panel/Target_label
 
@export var target_min := 50.0
@export var target_max := 60.0
 
var signal_strength = 0.0
var is_won = false
var is_wave_active = false
var step := 0
 
var texts = [
"Добро пожаловать в Space Waves.",
"Ваша задача — довести волну до приемника.",
"Слева источник сигнала - ваша станция.",
"Справа планета Земля - приемник.",
"Нажмите кнопку, чтобы отправить волну.",
"Сигнал ослабевает с расстоянием.",
"Используйте усилитель.",
"В игре можно использовать больше одного усилителя",
"Иногда одного усиления недостаточно.",
"Комбинируйте модули.",
"ВНИМАНИЕ: цель изменилась.",
"Target теперь отрицательный.",
"Появился фазовый модуль.",
"Он инвертирует сигнал.",
"Используйте его, чтобы выиграть."
]
 
func _ready():
	dim.color.a = 0.0
	win_text.visible = false
	win_button.visible = false
	denchik1.modulate.a = 0.0
	denchik2.modulate.a = 0.0
	denchik3.modulate.a = 0.0
	slot1.modulate.a = 0.0
	slot2.modulate.a = 0.0
	slot3.modulate.a = 0.0
 
	run_button.visible = false
 
	textline.text = texts[step]
 
	button.pressed.connect(next_step)
	run_button.pressed.connect(_on_run_pressed)
	win_button.pressed.connect(_on_win_pressed)
 
func _process(delta):
	print(signal_strength)
	var sources = get_tree().get_nodes_in_group("sources")
	var modifiers = get_tree().get_nodes_in_group("modifiers")
 
	var total_value := 0.0
 
	for s in sources:
		var src = s as SignalSource
		if src == null:
			continue
 
		var value = src.power
		src.wave.phase_sign = 1.0
		var start = src.wave.global_position
		var end = receiver.global_position
 
	
 	
		for m in modifiers:
			var ab = end - start
			var ap = m.global_position - start
			
			var t = ap.dot(ab) / ab.length_squared()
			
			var closest = start + ab * t
			var dist = m.global_position.distance_to(closest)
			
			if t >= 0.0 and t <= 1.0 and dist < 45.0:
				value = m.apply(value)
				if m.is_phase:
					src.wave.phase_sign *= -1.0
 
		var distance = start.distance_to(end)
		value *= 1.0 / (1.0 + distance / 200.0)
 
		# управление волной
		src.wave.receiver = receiver
		src.wave.is_active = is_wave_active
		src.wave.target_amplitude = value * 0.2
 
		total_value += value
 
	signal_strength = total_value
 
	check_win()
	update_ui()
 
func update_ui():
	var total_source := 0.0
 
	for s in get_tree().get_nodes_in_group("sources"):
		var src = s as SignalSource
		if src != null:
			total_source += src.power
 
	source_label.text = "Source: " + str(int(total_source))
	signal_label.text = "Signal: " + str(int(signal_strength))
	target_label.text = "Target: " + str(int(target_min)) + "-" + str(int(target_max))
 
func check_win():
	if is_won:
		return
 
	if signal_strength >= target_min and signal_strength <= target_max:
		win()
 
func win():
	is_won = true
	is_wave_active = false
 
	# плавно гасим все волны
	for s in get_tree().get_nodes_in_group("sources"):
		var src = s as SignalSource
		if src != null:
			src.wave.target_amplitude = 0.0
 
	await get_tree().create_timer(2).timeout
	show_win_screen()
 
func show_win_screen():
	win_text.visible = true
	win_button.visible = true
 
	var tween = create_tween()
	tween.tween_property(dim, "color:a", 0.7, 0.5)
	tween.parallel().tween_property(win_text, "modulate:a", 1.0, 0.5)
	tween.parallel().tween_property(win_button, "modulate:a", 1.0, 0.5)
 
func _on_run_pressed():
	is_wave_active = !is_wave_active
 
func _on_win_pressed():
	ProjectSettings.set_setting("game/tutorial_passed",true)
	ProjectSettings.save()
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
 
func next_step():
	step += 1
 
	if step == 4:
		run_button.visible = true
 
	if step == 6:
		var t = create_tween()
		create_tween().parallel().tween_property(slot1, "modulate:a", 1.0, 0.5)
		create_tween().parallel().tween_property(denchik1, "modulate:a", 1.0, 0.5)
 
	if step == 7:
		create_tween().parallel().tween_property(slot2, "modulate:a", 1.0, 0.5)
		create_tween().parallel().tween_property(denchik2, "modulate:a", 1.0, 0.5)
 
	if step == 10:
		target_min = -25
		target_max = -10
 
		var t = create_tween()
		t.parallel().tween_property(slot3, "modulate:a", 1.0, 0.5)
		t.parallel().tween_property(denchik3, "modulate:a", 1.0, 0.5)
	if step >= texts.size():
		button.visible = false
		return
 
	textline.text = texts[step]
 
func distance_to_segment(point, a, b):
	var ab = b - a
	var t = ((point - a).dot(ab) / ab.length_squared())
	t = clamp(t, 0.0, 1.0)
	var closest = a + ab * t
	return point.distance_to(closest)
