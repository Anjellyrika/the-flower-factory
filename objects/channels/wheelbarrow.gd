## Wheelbarrows carry water forward after a short "filling time" delay and can be rotated.
## Input on one side, output on the opposite side
## Interact to adjust the rotation
extends Channel

const DIRECTION_FRAMES: SpriteFrames = preload("res://objects/channels/wheelbarrow_frames.tres")

@export var play_tutorial: bool = false

var _pour_tween: Tween

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx_player: AudioStreamPlayer2D = $SFX

func _ready() -> void:
	sprite.sprite_frames = DIRECTION_FRAMES
	flow_ready.connect(_start_pouring)
	_update_sprite()


func interact() -> void:
	if play_tutorial and not TutorialState.wheelbarrow_done:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/level1.dialogue"), "interact_wheelbarrow")
		await DialogueManager.dialogue_ended
		TutorialState.wheelbarrow_done = true
		return
	rotate_clockwise()
	sfx_player.play()


func rotate_clockwise() -> void:
	rotation += PI / 2.0
	_update_sprite()
	changed.emit()


func set_watered(value: bool) -> void:
	if watered == value:
		return
	super(value)
	_update_sprite()


func _start_pouring() -> void:
	_update_sprite()
	if not can_flow:
		return
	_pour_tween = create_tween()
	_pour_tween.tween_property(sprite, "position", Vector2(output_direction) * 5.0, 0.12)
	_pour_tween.tween_property(sprite, "position", Vector2.ZERO, 0.18)


func _update_sprite() -> void:
	if _pour_tween:
		# Stop pouring animation when another animation is queued
		_pour_tween.kill()
		_pour_tween = null
	sprite.position = Vector2.ZERO
	if can_flow:
		sprite.animation = &"pouring"
	else:
		sprite.animation = &"watered" if watered else &"directions"
	sprite.rotation = -rotation
	match get_output_direction():
		Vector2i.LEFT:
			sprite.frame = 0
		Vector2i.RIGHT:
			sprite.frame = 1
		Vector2i.UP:
			sprite.frame = 2
		Vector2i.DOWN:
			sprite.frame = 3
