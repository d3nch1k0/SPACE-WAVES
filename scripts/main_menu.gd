extends Control

func _ready() -> void:
	
	
	var title := $TitleLabel
	title.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(title, "modulate:a", 1.0, 5)
	if not ProjectSettings.has_setting("game/tutorial_passed"):
		ProjectSettings.set_setting("game/tutorial_passed", false)
		ProjectSettings.save()

func _on_texture_button_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	if not ProjectSettings.get_setting("game/tutorial_passed",false):
		get_tree().change_scene_to_file("res://scenes/guide.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/level_select.tscn")
	


func _on_more_button_down() -> void:
	GameManager.go_to_more_select()
	
func _on_exit_button_down() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().quit()
