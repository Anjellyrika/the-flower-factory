## Flowers must be connected to water to win the level.
## Input from any of four sides
class_name Flower
extends WaterReceiver

signal bloomed

@export var start_bloomed := false

@onready var sfx_player: AudioStreamPlayer2D = $SFX
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var is_bloomed := false


func _ready() -> void:
	is_bloomed = start_bloomed
	animated_sprite.play("bloom" if is_bloomed else "wilt")


# Watered flowers stay in bloom
func set_watered(value: bool) -> void:
	super.set_watered(value)
	animated_sprite.self_modulate = Color.WHITE
	if value and not is_bloomed:
		is_bloomed = true
		animated_sprite.play("bloom")
		bloomed.emit()
		sfx_player.play()
