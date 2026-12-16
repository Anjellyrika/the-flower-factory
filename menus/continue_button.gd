extends TextureButton

@export var water_system: WaterSystem


func _ready() -> void:
	hide()
	water_system.level_completed.connect(_on_level_completed)


func _on_level_completed() -> void:
	disabled = false
	show()
