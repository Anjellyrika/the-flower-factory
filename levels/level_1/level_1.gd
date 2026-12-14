extends Node2D

const Weeds := preload("res://objects/obstacles/weeds.gd")


func _ready() -> void:
	DialogueManager.show_dialogue_balloon(load("res://dialogue/level1.dialogue"), "start")


func _on_continue_pressed() -> void:	
	DialogueManager.show_dialogue_balloon(load("res://dialogue/level1.dialogue"), "level1_complete")
	await DialogueManager.dialogue_ended

	if _all_weeds_cleared():
		AnimalFriends.unlock_animal('WALTER')

	get_tree().change_scene_to_file("res://levels/level_2/level_2.tscn")


func _all_weeds_cleared() -> bool:
	for object in $Objects.get_children():
		if object is Weeds:
			return false
	return true
