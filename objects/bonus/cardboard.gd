extends Node2D
signal fixed

@onready var sprite_state = $AnimatedSprite2D

func _ready() -> void:
	sprite_state.play("upturned")


func interact() -> void:
	if (sprite_state.animation == 'fixed'):
		return
	sprite_state.play("fixed")
	DialogueManager.show_dialogue_balloon(load("res://dialogue/level1.dialogue"), "bonus_dialogue")
	await DialogueManager.dialogue_ended
	fixed.emit()
	
