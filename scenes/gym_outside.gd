extends StaticBody2D



func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	Global.is_inside_gym = true
	get_tree().change_scene_to_file("res://gym.tscn")
