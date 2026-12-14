extends Node

const all_animals: Dictionary[String, PackedScene] = {
	'CAT': preload("res://entity/cat.tscn"),
	'DUCK': preload("res://entity/cat.tscn"),
	'BAT': preload("res://entity/cat.tscn"),
	'WALTER': preload("res://entity/cat.tscn")
}

var unlocked: Array[String] = []

func unlock_animal(animal: String):
	unlocked.append(animal)
	
