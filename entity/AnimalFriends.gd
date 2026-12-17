extends Node

const all_animals: Dictionary[String, PackedScene] = {
	'CAT': preload("res://entity/cat.tscn"),
	'DUCK': preload("res://entity/duck.tscn"),
	'BAT': preload("res://entity/bat.tscn"),
	'WALTER': preload("res://entity/walter.tscn")
}

enum SeedPacketChoices { NONE, OLD_BENCH, ROCK_PATH }

const MAIN_ANIMALS := {
	"Julia": "CAT",
	"Pan": "DUCK",
	"Ginto": "BAT",
	"Walter": "WALTER"
}

const SIDE_ANIMALS := {
	"Tuko": SeedPacketChoices.ROCK_PATH,
	"Snake": SeedPacketChoices.ROCK_PATH,
	"Sunbird": SeedPacketChoices.ROCK_PATH,
	"Cat": SeedPacketChoices.OLD_BENCH,
	"Goose": SeedPacketChoices.OLD_BENCH,
	"Bunny": SeedPacketChoices.OLD_BENCH
}

var seedpacket_choice = SeedPacketChoices.NONE
var unlocked: Array[String] = []

func unlock_animal(animal: String):
	unlocked.append(animal)


func is_unlocked(animal_name: String) -> bool:
	if animal_name in MAIN_ANIMALS:
		return MAIN_ANIMALS[animal_name] in unlocked
	if animal_name in SIDE_ANIMALS:
		return SIDE_ANIMALS[animal_name] == seedpacket_choice
	return false
