extends Area2D

signal walk_to_player
var can_walk := false

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	can_walk = true

func walk_to(position: Vector2, is_right: bool):
	if is_right:
		self.position -= Vector2(2, 0)
	else:
		self.position += Vector2(2, 0)
