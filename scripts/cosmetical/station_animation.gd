extends Sprite2D
func _ready():
	var base_y = position.y
	var tween = create_tween()
	tween.set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position:y", base_y - 10, 1.0)
	tween.tween_property(self, "position:y", base_y + 10, 1.0)
	
"res://scripts/cosmetical/station_animation.gd"
