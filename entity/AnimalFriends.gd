extends Node

const all_animals: Dictionary[String, PackedScene] = {
	'CAT': preload("res://entity/cat.tscn"),
	'DUCK': preload("res://entity/duck.tscn"),
	'BAT': preload("res://entity/cat.tscn"),
	'WALTER': preload("res://entity/cat.tscn")
}

enum SeedPacketChoices { NONE, OLD_BENCH, ROCK_PATH }

var seedpacket_choice = SeedPacketChoices.NONE
var unlocked: Array[String] = []

func unlock_animal(animal: String):
	unlocked.append(animal)
	
