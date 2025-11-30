extends Node

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	Global.player_position = Vector2(-740.0, -1394.0)
	Global.is_inside_gym = false
	get_tree().change_scene_to_file("res://scenes/main.tscn")
