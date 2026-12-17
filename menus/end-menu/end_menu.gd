extends Control

@onready var main_animals = $CenterContainer/VBoxContainer/Main
@onready var side_animals = $CenterContainer/VBoxContainer/Side


func _ready() -> void:
	for container in [main_animals, side_animals]:
		for button in container.get_children():
			if button is TextureButton:
				button.disabled = not AnimalFriends.is_unlocked(button.name)
				if button.disabled:
					button.self_modulate = Color(0, 0, 0, 0.5)

func _on_quit_pressed() -> void:
	get_tree().quit()
