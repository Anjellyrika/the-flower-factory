extends Control

const FRAME_PATH := "res://assets/art/cutscene/intro/%s.png"

var _frame_tween: Tween
var _finish_requested = false

@onready var _current: TextureRect = $FrameA
@onready var _incoming: TextureRect = $FrameB


func _ready() -> void:
	SfxPlayer.play(preload("res://assets/sounds/dreaming of a better tomorrow.mp3"), -10)
	DialogueManager.show_dialogue_balloon(preload("res://dialogue/prologue.dialogue"), "start")


func tween_background_color(target_color: Color, duration: float = 1.5) -> void:
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property($ColorRect, "color", target_color, duration)


func show_frame(frame_name: String, duration: float = 0.6) -> void:
	var path := FRAME_PATH % frame_name
	var texture := load(path) as Texture2D
	assert(texture != null, "Missing or invalid cutscene texture at " + path)
	_transition_to(texture, duration)


func hide_frame(duration: float = 0.6) -> void:
	_transition_to(null, duration)


func finish_intro() -> void:
	if _finish_requested:
		return
	_finish_requested = true
	get_tree().change_scene_to_file("res://levels/level_1/level_1.tscn")


func _transition_to(texture: Texture2D, duration: float) -> void:
	if _frame_tween:
		_frame_tween.kill()
		_finish_transition()
	if texture == _current.texture:
		return

	_incoming.texture = texture
	if duration <= 0.0:
		_finish_transition()
		return

	_incoming.modulate.a = 0.0
	_frame_tween = create_tween()
	_frame_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	if texture:
		# Fade to next frame
		_frame_tween.tween_property(_incoming, "modulate:a", 1.0, duration)
	else:
		# Fade to black
		_frame_tween.tween_property(_current, "modulate:a", 0.0, duration)
	_frame_tween.tween_callback(_finish_transition)


func _finish_transition() -> void:
	# Replace current frame with incoming one
	_current.texture = _incoming.texture
	_current.modulate.a = 1.0
	_incoming.texture = null
	_frame_tween = null


func _on_skip_pressed() -> void:
	print("skip")
	finish_intro()
