extends Control

var DIALOGUE := preload("res://dialogue/gameover.dialogue")

@onready var main_animals = $CenterContainer/VBoxContainer/Main
@onready var side_animals = $CenterContainer/VBoxContainer/Side


func _ready() -> void:
	$MusicPlayer.play()
	for container in [main_animals, side_animals]:
		for button in container.get_children():
			if button is TextureButton:
				button.disabled = not AnimalFriends.is_unlocked(button.name)
				if button.disabled:
					button.self_modulate = Color(0, 0, 0, 0.5)


func _on_quit_pressed() -> void:
	AnimalFriends.unlocked.clear()
	AnimalFriends.seedpacket_choice = AnimalFriends.SeedPacketChoices.NONE
	get_tree().change_scene_to_file("res://menus/main-menu/main-menu.tscn")


func _on_julia_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "julia")


func _on_pan_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "pan")


func _on_ginto_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "ginto")


func _on_walter_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "walter")


func _on_tuko_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "tuko")


func _on_snake_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "snake")


func _on_sunbird_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "sunbird")


func _on_cat_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "cat")


func _on_goose_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "goose")


func _on_bunny_pressed() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGUE, "bunny")
