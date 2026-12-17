class_name BonusAnimal
extends Node2D

@export_range(0.1, 10.0, 0.1) var animation_duration: float = 2.0
@export var exit_offset := Vector2.ZERO
@export var exit_animation: StringName = &"default"

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var original_position: Vector2

func play_bonus(_objects_layer: TileMapLayer) -> void:
	original_position = global_position


func leave() -> void:
	sprite.play(exit_animation)
	var tween := create_tween()
	tween.tween_property(self, "global_position", original_position + exit_offset, animation_duration)
	await tween.finished
	queue_free()
