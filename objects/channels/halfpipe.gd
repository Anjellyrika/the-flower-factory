extends Channel

@export var full_texture: Texture2D = preload("res://assets/art/pipe-full.png")
@export var extra_outputs: Array[Vector2i] = []

@onready var sprite: Sprite2D = $Sprite2D
@onready var empty_texture := sprite.texture


func get_targets() -> Array[Vector2i]:
	var targets := super()
	for direction in extra_outputs:
		targets.append(cell + Vector2i(Vector2(direction).rotated(rotation).round()))
	return targets


func set_watered(value: bool) -> void:
	if watered == value:
		return
	super(value)
	sprite.texture = full_texture if watered else empty_texture
	sprite.self_modulate = Color.WHITE
