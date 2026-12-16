extends BonusAnimal

func play_bonus(objects_layer: TileMapLayer) -> void:
	super(objects_layer)
	var target_position := objects_layer.to_global(objects_layer.map_to_local(Vector2i(7, 2)))
	var tween := create_tween()
	tween.tween_property(self, "global_position", target_position, animation_duration)
	await tween.finished
