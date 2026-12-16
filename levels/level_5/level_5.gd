extends Node2D


func _ready() -> void:
	DialogueManager.show_dialogue_balloon(load("res://dialogue/level5.dialogue"), "start")

func _on_continue_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_6/level6.tscn")


func _on_fig_tree_roots_tree_watered() -> void:
	AnimalFriends.unlock_animal('BAT')
