extends Node2D

@onready var fig_tree: AnimatedSprite2D = $BonusNodes/Tree
@onready var bat: BonusAnimal = $BonusNodes/Bat
@onready var branch: Channel = $BonusNodes/Branch

var DIALOGUE := preload("res://dialogue/level6.dialogue")

func _ready() -> void:
	fig_tree.play("fruiting" if 'BAT' in AnimalFriends.unlocked else "default")
	bat.hide()
	branch.hide()
	DialogueManager.show_dialogue_balloon(DIALOGUE, "start")
	await DialogueManager.dialogue_ended
	if 'BAT' in AnimalFriends.unlocked:
		play_bonus()
		DialogueManager.show_dialogue_balloon(DIALOGUE, "bat_bonus")
		await DialogueManager.dialogue_ended
		$WaterSystem.register_receiver(branch)
		$WaterSystem.update_water_flow()
		
func play_bonus() -> void:
	play_shake_sound()
	var tree_tween := create_tween()
	tree_tween.tween_property(fig_tree, "position:x", 6.0, 0.1).as_relative()
	tree_tween.tween_property(fig_tree, "position:x", -10.0, 0.2).as_relative()
	tree_tween.tween_property(fig_tree, "position:x", 6.0, 0.1).as_relative()
	
	bat.show()
	branch.show()
	
	var branch_tween := create_tween()
	branch_tween.set_trans(Tween.TRANS_QUAD)
	branch_tween.set_ease(Tween.EASE_IN)
	branch_tween.tween_property(branch, "position:y", 3 * 64, 0.5).as_relative()
	await branch_tween.finished
	
func play_shake_sound() -> void:
	for i in range(4):
		if i > 0:
			await get_tree().create_timer(0.1).timeout
		$BonusNodes/SFX.play()


func _on_continue_pressed() -> void:
	$CanvasLayer/Continue.hide()
	
	if 'BAT' in AnimalFriends.unlocked and 'WALTER' not in AnimalFriends.unlocked:
		DialogueManager.show_dialogue_balloon(DIALOGUE, 'walter_second_chance')
		await DialogueManager.dialogue_ended
		AnimalFriends.unlock_animal("WALTER")
	
	var fade_to_black_tween := create_tween()
	fade_to_black_tween.tween_property($CanvasLayer/NightFilter, "color", Color.BLACK, 1.5)

	await fade_to_black_tween.finished
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://levels/level_7/level7.tscn")
