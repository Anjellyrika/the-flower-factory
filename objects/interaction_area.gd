## Add as a child of an object with an interact() method.
extends Area2D

const OUTLINE_SHADER := preload("res://objects/interaction_outline.gdshader")

@onready var object_node: Node2D = get_parent() as Node2D

var _sprite: CanvasItem
var _original_material: Material
var _outline := ShaderMaterial.new()


func _ready() -> void:
	for child in object_node.get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			_sprite = child
			_original_material = _sprite.material
			break
	_outline.shader = OUTLINE_SHADER
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("add_interactable"):
		body.add_interactable(object_node)
		if _sprite:
			_sprite.material = _outline


func _on_body_exited(body: Node2D) -> void:
	if body.has_method("remove_interactable"):
		body.remove_interactable(object_node)
		if _sprite:
			_sprite.material = _original_material
