extends Node2D

@onready var _objects: TileMapLayer = $Objects
@onready var _rock_bonus: StaticBody2D = $"Objects/Rock-Bonus"
@onready var _hose_bonus: Channel = $"BonusNodes/Hose-Bonus"
@onready var _cat: BonusAnimal = $BonusNodes/Cat
@onready var _water_system: WaterSystem = $WaterSystem
@onready var _player: CharacterBody2D = $Player

var _bonus_started: bool = false

func _ready() -> void:
	if 'CAT' in AnimalFriends.unlocked:
		reveal_bonus()


func reveal_bonus() -> void:
	if _bonus_started:
		return
	_bonus_started = true
	_player.set_physics_process(false)
	_player.set_process_unhandled_input(false)

	_cat.reparent(self)
	_cat.show()
	DialogueManager.show_dialogue_balloon(load("res://dialogue/bonus.dialogue"), "start")


func play_bonus() -> void:
	await _cat.play_bonus(_objects)

	# Slide the rock away
	_hose_bonus.reparent(_objects)
	_objects.move_child(_hose_bonus, _rock_bonus.get_index())
	_hose_bonus.show()
	var rock_cell := _objects.local_to_map(_rock_bonus.position)
	var destination := _objects.map_to_local(rock_cell + Vector2i.DOWN)
	var tween := create_tween()
	tween.tween_property(_rock_bonus, "position", destination, 0.5)
	await tween.finished
	
	await _cat.leave()

	_water_system.register_receiver(_hose_bonus)
	_water_system.update_water_flow()
	_player.set_physics_process(true)
	_player.set_process_unhandled_input(true)


func _on_birdbath_filled() -> void:
	AnimalFriends.unlock_animal('DUCK')


func _on_continue_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_4/level4.tscn")
