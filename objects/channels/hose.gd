## Hoses supply water from a distance and without following an input direction.
## Input on one side, output on the opposite side
## Interact to adjust the distance
extends Channel

const HOSE_UP: AudioStream = preload("res://assets/sounds/hose_up.wav")
const HOSE_DOWN: AudioStream = preload("res://assets/sounds/hose_down_trimmed.wav")
const DIRECTION_FRAMES: SpriteFrames = preload("res://objects/channels/hose_frames.tres")

const SPOUT_OFFSETS := {
	Vector2i.LEFT: Vector2(-18, -20),
	Vector2i.RIGHT: Vector2(18, -20),
	Vector2i.UP: Vector2(0, -26),
	Vector2i.DOWN: Vector2(0, 26),
}

@export_range(2, 4, 1) var distance := 2
@export var play_tutorial: bool = false

@onready var pressure_label: Label = $PressureLabel
@onready var sfx: AudioStreamPlayer2D = $SFX
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var trajectory: Line2D = $Trajectory

func _ready() -> void:
	pressure_label.text = str(distance - 1)
	sprite.sprite_frames = DIRECTION_FRAMES
	_update_sprite()
	_update_trajectory()
	flow_ready.connect(_update_trajectory_visibility)
	_update_trajectory_visibility()


func interact() -> void:
	if play_tutorial and not TutorialState.hose_done:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/level1.dialogue"), "interact_hose")
		await DialogueManager.dialogue_ended
		TutorialState.hose_done = true
		return
	adjust_pressure()


func get_targets() -> Array[Vector2i]:
	return [cell + get_output_direction() * distance]


func can_supply(_target: WaterReceiver) -> bool:
	return true


func set_watered(value: bool) -> void:
	super.set_watered(value)
	_update_trajectory_visibility()


func _update_trajectory_visibility() -> void:
	trajectory.visible = can_flow


func adjust_pressure() -> void:
	distance = 2 if distance == 4 else distance + 1
	pressure_label.text = str(distance - 1)
	_update_sprite()
	_update_trajectory()
	sfx.stream = HOSE_UP if distance == 4 else HOSE_DOWN
	sfx.play()
	changed.emit()


func _update_sprite() -> void:
	sprite.rotation = -rotation
	match get_output_direction():
		Vector2i.LEFT:
			sprite.animation = &"left"
		Vector2i.RIGHT:
			sprite.animation = &"right"
		Vector2i.UP:
			sprite.animation = &"up"
		Vector2i.DOWN:
			sprite.animation = &"down"
	sprite.frame = 4 - distance


func _update_trajectory() -> void:
	trajectory.rotation = -rotation
	trajectory.clear_points()

	var direction := get_output_direction()
	var origin: Vector2 = SPOUT_OFFSETS[direction]
	var target := Vector2(direction) * distance * 64.0
	var height := 48.0 if direction.x != 0 else 0.0

	for i in range(21):
		var t := i / 20.0
		var point := origin.lerp(target, t)
		point.y -= 4.0 * height * t * (1.0 - t)
		trajectory.add_point(point)

	$Trajectory/Water.points = trajectory.points
	$Trajectory/Highlight.points = trajectory.points
