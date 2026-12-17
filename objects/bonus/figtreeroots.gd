extends WaterReceiver

signal tree_watered

@export var sprite_state: String = 'left'

# Remember watered state so rewatering doesn't retrigger the bonus
var is_watered = false


func _ready() -> void:
	$AnimatedSprite2D.play(sprite_state)


func set_watered(value: bool) -> void:
	super.set_watered(value)
	if value and not is_watered:
		is_watered = true
		tree_watered.emit()
