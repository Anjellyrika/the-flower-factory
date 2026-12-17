extends AnimatedSprite2D

@onready var sprite_scale := scale
@onready var sprite_modulate := modulate


func _ready() -> void:
	animation_changed.connect(_update_appearance)
	_update_appearance()


func _update_appearance() -> void:
	if animation == &"wilt":
		scale = sprite_scale * 0.65
		modulate = Color("#85c337")
	else:
		scale = sprite_scale
		modulate = sprite_modulate
