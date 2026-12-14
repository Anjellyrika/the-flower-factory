extends Node2D


func _ready() -> void:
	SfxPlayer.play(preload("res://assets/sounds/dreaming of a better tomorrow.mp3"), -10)


func tween_background_color(target_color: Color, duration: float = 1.5) -> void:
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property($ColorRect, "color", target_color, duration)
