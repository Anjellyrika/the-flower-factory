class_name Weeds
extends Node2D

signal pulled

var _pulling := false


func interact() -> void:
	if _pulling:
		return
	_pulling = true
	$InteractionArea.monitoring = false

	var tween := create_tween()
	tween.tween_property($Sprite2D, "position", Vector2.UP * 16.0, 0.3)
	tween.parallel().tween_property($Sprite2D, "modulate:a", 0.0, 0.3)
	await tween.finished

	pulled.emit()
	var layer := get_parent() as TileMapLayer
	if layer != null:
		layer.erase_cell(layer.local_to_map(position))
	else:
		queue_free()
