extends WaterReceiver

signal tree_watered

@onready var sprite_state = $AnimatedSprite2D

# Remember watered state so rewatering doesn't retrigger the bonus
var is_watered = false


func set_watered(value: bool) -> void:
	super.set_watered(value)
	if value and not is_watered:
		is_watered = true
		tree_watered.emit()
