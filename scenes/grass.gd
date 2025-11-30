extends StaticBody2D

class_name Grass

@onready var sprite = $Sprite2D
@onready var battle_transition: Control = $Battle_Transition
var is_shaking = false

func _ready():
	sprite.scale = Vector2.ONE
	sprite.rotation_degrees = 0

func _on_area_2d_body_entered(body) -> void:
	if body.name == "Player" and not is_shaking:
		shake()
	

func shake():
	is_shaking = true
	var tween = create_tween()

	tween.tween_property(sprite, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property(sprite, "rotation_degrees", randf_range(-5, 5), 0.05)

	tween.tween_property(sprite, "scale", Vector2(1, 1), 0.1)
	tween.tween_property(sprite, "rotation_degrees", 0, 0.1)

	tween.finished.connect(func(): is_shaking = false)
