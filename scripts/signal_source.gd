extends Node2D
class_name SignalSource
@export var texture: Texture2D
@onready var wave = $Wave
@onready var sprite = $Sprite2D
@export var power := 50.0

func _ready():
	if texture != null:
		sprite.texture = texture
	add_to_group("sources")
