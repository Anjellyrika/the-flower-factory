extends Node2D

const Choice = AnimalFriends.SeedPacketChoices

var DIALOGUE := preload("res://level7.dialogue")

func _enter_tree() -> void:
	var choice = AnimalFriends.seedpacket_choice
	assert(choice != Choice.NONE, "No choice made in Level 4.")
	match choice:
		Choice.OLD_BENCH:
			$"Objects/B-FlowerBud1".free()
			$"Objects/B-FlowerBud2".free()
			$"BonusNodes-RockPath".hide()
		Choice.ROCK_PATH:
			$"Objects/A-FlowerBud1".free()
			$"Objects/A-FlowerBud2".free()
			$"BonusNodes-OldBench".hide()
		_:
			push_error("No choice made in Level 4.")


func _ready() -> void:
	$CanvasLayer/SunriseFilter.show()
	var fade_in_tween := create_tween()
	fade_in_tween.tween_property($CanvasLayer/SunriseFilter, "color", Color.WHITE, 1.5)

	await fade_in_tween.finished
	await get_tree().create_timer(0.5).timeout
	
	DialogueManager.show_dialogue_balloon(DIALOGUE, 'start')

func _on_continue_pressed() -> void:
	if 'WALTER' in AnimalFriends.unlocked:
		DialogueManager.show_dialogue_balloon(DIALOGUE, 'walter_bonus')
		await DialogueManager.dialogue_ended
	get_tree().change_scene_to_file("res://menus/end-menu/end-menu.tscn")
