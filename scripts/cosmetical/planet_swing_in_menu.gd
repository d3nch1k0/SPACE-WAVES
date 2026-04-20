extends Sprite2D

func _ready() -> void:
	var tween := create_tween()
	tween.set_loops()
	tween.tween_property(self, "position", Vector2(576, 250), 1)\
	.set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position", Vector2(576, 232), 1)\
	.set_trans(Tween.TRANS_SINE)
	
