extends WaterReceiver

signal filled

@onready var sprite_state = $AnimatedSprite2D

# Remember filled state so rewatering doesn't retrigger the bonus
var is_filled = false

func _ready() -> void:
	sprite_state.play("dry")


func set_watered(value: bool) -> void:
	super.set_watered(value)
	if value and not is_filled:
		is_filled = true
		sprite_state.play("watered")
		filled.emit()
