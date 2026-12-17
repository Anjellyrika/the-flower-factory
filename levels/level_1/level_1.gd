extends Node2D

const DIALOGUE := preload("res://dialogue/level1.dialogue")

func _ready() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "start")

func _on_all_weeds_cleared() -> void:
	AnimalFriends.unlock_animal("WALTER")
	DialogueManager.show_dialogue_balloon(DIALOGUE, "weeds_cleared")
	await DialogueManager.dialogue_ended

func _on_continue_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "level1_complete")
	await DialogueManager.dialogue_ended
	get_tree().change_scene_to_file("res://levels/level_2/level_2.tscn")
