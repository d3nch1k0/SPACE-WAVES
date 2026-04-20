extends Control

func _ready() -> void:
	pass


func _on_back_button_down() -> void:
	await get_tree().create_timer(0.3).timeout
	GameManager.go_to_menu()




func _on_play_1_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/levels/level_1.tscn")


func _on_play_2_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/levels/level_2.tscn")


func _on_play_3_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/levels/level_3.tscn")


func _on_play_4_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/levels/level_4.tscn")


func _on_play_5_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/levels/level_5.tscn")


func _on_guide_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_file("res://scenes/guide.tscn")
