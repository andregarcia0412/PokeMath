extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var pokemon_name: String

func _ready() -> void:
	pokemon_name = animated_sprite_2d.animation.split("_")[0]

func _on_animated_sprite_2d_animation_changed() -> void:
	pokemon_name = animated_sprite_2d.animation.split("_")[0]
