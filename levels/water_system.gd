class_name WaterSystem
extends Node

signal level_completed
signal all_weeds_cleared

const SPLASH_SCENE := preload("res://objects/map_tiles/splash.tscn")

@export var objects_layer: TileMapLayer
@export var ground_layer: TileMapLayer

var receivers: Dictionary[Vector2i, WaterReceiver] = {}
var _weed_cells: Dictionary[Vector2i, Weeds] = {}
var _water_sources: Array[Channel] = []
var _splashes: Dictionary[Vector2i, Node2D] = {}
var _splash_parent: Node2D
var _flowers: Array[Flower] = []

func _ready() -> void:
	objects_layer.update_internals()
	for object in objects_layer.get_children():
		if object is Weeds:
			var cell := objects_layer.local_to_map(object.position)
			_weed_cells[cell] = object
			object.pulled.connect(_on_weeds_pulled.bind(cell))
		if object is Flower: # Record flower locations
			_flowers.append(object)
			object.bloomed.connect(_on_flower_bloomed)
		if object is WaterReceiver: # Record channel locations
			register_receiver(object)
	_splash_parent = Node2D.new()
	_splash_parent.name = "Splashes"
	objects_layer.add_child(_splash_parent)
	update_water_flow()
	_on_flower_bloomed()


func register_receiver(receiver: WaterReceiver) -> void:
	receiver.cell = objects_layer.local_to_map(objects_layer.to_local(receiver.global_position))
	receivers[receiver.cell] = receiver
	if receiver is Channel:
		var channel = receiver
		channel.changed.connect(update_water_flow)
		channel.flow_ready.connect(update_water_flow)
		if channel is WaterSource or channel.act_as_water_source:
			_water_sources.append(receiver)
			receiver.set_watered(true)


func get_receiver_at(cell: Vector2i) -> WaterReceiver:
	if _weed_cells.has(cell):
		return null
	return receivers.get(cell)


func _on_weeds_pulled(cell: Vector2i) -> void:
	_weed_cells.erase(cell)
	if _weed_cells.is_empty():
		all_weeds_cleared.emit()
	update_water_flow()


func _on_flower_bloomed() -> void:
	if _flowers.is_empty():
		return
	for flower in _flowers:
		if not flower.is_bloomed:
			return
	level_completed.emit()


func update_water_flow() -> void:
	var watered_receivers: Array[WaterReceiver] = []
	watered_receivers.assign(_water_sources)
	var wet_cells: Dictionary[Vector2i, bool] = {}
	var receivers_checked = 0
	while receivers_checked < watered_receivers.size():
		var current_receiver = watered_receivers[receivers_checked]
		receivers_checked += 1
		
		if not current_receiver is Channel:
			continue
		
		var current_channel = current_receiver
		if not current_channel.can_flow:
			continue
		
		for target_cell in current_channel.get_targets():
			# Find valid receiver object in cell
			var target_receiver = get_receiver_at(target_cell)
			if target_receiver == null:
				if _is_empty_ground(target_cell):
					wet_cells[target_cell] = true
				continue
			if target_receiver in watered_receivers:
				continue
			# Check input direction
			if current_channel.can_supply(target_receiver):
				watered_receivers.append(target_receiver)

	# Update watered state in all receivers
	for receiver in receivers.values():
		receiver.set_watered(receiver in watered_receivers)
	_update_splashes(wet_cells)


func _is_empty_ground(cell: Vector2i) -> bool:
	if ground_layer == null:
		push_warning("Invalid ground layer.")
		return false
	var world_position := objects_layer.to_global(objects_layer.map_to_local(cell))
	var ground_cell := ground_layer.local_to_map(ground_layer.to_local(world_position))
	if ground_layer.get_cell_source_id(ground_cell) == -1: # No painted tile
		return false
	for object in objects_layer.get_children():
		if object == _splash_parent:
			continue
		var object_cell := objects_layer.local_to_map(objects_layer.to_local(object.global_position))
		if object_cell == cell:
			return false
	return true


func _update_splashes(wet_cells: Dictionary[Vector2i, bool]) -> void:
	for cell in _splashes.keys():
		if not wet_cells.has(cell):
			_splashes[cell].queue_free()
			_splashes.erase(cell)
	for cell in wet_cells:
		if _splashes.has(cell):
			continue
		var splash := SPLASH_SCENE.instantiate() as Node2D
		_splash_parent.add_child(splash)
		splash.position = objects_layer.map_to_local(cell)
		_splashes[cell] = splash
