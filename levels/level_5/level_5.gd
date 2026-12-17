extends Node2D

@onready var _objects: TileMapLayer = $Objects
@onready var _duck: BonusAnimal = $Duck
@onready var _player: CharacterBody2D = $Player
@onready var _hose_bonus: Channel = $Objects/HoseBonus

var fig_tree_watered = false
var _bonus_started = false

func _ready() -> void:
	DialogueManager.show_dialogue_balloon(load("res://dialogue/level5.dialogue"), "start")
	await DialogueManager.dialogue_ended
	if 'DUCK' in AnimalFriends.unlocked:
		DialogueManager.show_dialogue_balloon(load("res://dialogue/level5.dialogue"), "duck_bonus")
		await DialogueManager.dialogue_ended
		reveal_bonus()

func reveal_bonus() -> void:
	if _bonus_started:
		return
	_bonus_started = true
	_player.set_physics_process(false)
	_player.set_process_unhandled_input(false)
	_duck.show()
	await _duck.play_bonus(_objects)
	_hose_bonus.adjust_pressure()
	_player.set_physics_process(true)
	_player.set_process_unhandled_input(true)


func _on_continue_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_6/level6.tscn")


func _on_fig_tree_roots_tree_watered() -> void:
	if not fig_tree_watered:
		AnimalFriends.unlock_animal('BAT')
		fig_tree_watered = true
