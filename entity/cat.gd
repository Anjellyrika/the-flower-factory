class_name Cat
extends Node2D

@export_range(0.1, 10.0, 0.1) var animation_duration: float = 2.0
@onready var sprite = $Sprite2D

var original_position: Vector2

func play_bonus(objects_layer: TileMapLayer) -> void:
	global_position = objects_layer.to_global(objects_layer.map_to_local(Vector2i(7, 0)))
	original_position = global_position
	var target_position := objects_layer.to_global(objects_layer.map_to_local(Vector2i(7, 2)))
	var tween := create_tween()
	tween.tween_property(self, "global_position", target_position, animation_duration)
	await tween.finished


func leave() -> void:
	sprite.play('left')
	var tween := create_tween()
	tween.tween_property(self, "global_position", original_position + Vector2.LEFT * 64, animation_duration)
	await tween.finished
	queue_free()
