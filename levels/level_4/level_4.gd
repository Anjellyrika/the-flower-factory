extends Node2D


func _on_continue_pressed() -> void:
	DialogueManager.show_dialogue_balloon(preload("res://dialogue/seedpacketchoice.dialogue"), "start")
	await DialogueManager.dialogue_ended
	
	get_tree().change_scene_to_file("res://menus/end-menu/end-menu.tscn")

#TODO: Replace grass placeholder with bench
