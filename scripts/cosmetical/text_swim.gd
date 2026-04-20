extends Node
@onready var textline = self
func _ready():
	textline.position = Vector2(5,0)
	var tween = create_tween()
	
	tween.tween_property(textline, "position", Vector2(5,450), 100.0)
