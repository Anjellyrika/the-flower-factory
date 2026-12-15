class_name WaterReceiver
extends Node2D

var cell: Vector2i
var watered := false


func accepts_water(water_direction: Vector2i) -> bool:
	return true


func set_watered(value: bool) -> void:
	watered = value
