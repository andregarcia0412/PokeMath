extends Sprite2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if not Global.leader_defeated:
		Global.is_leader = true
		get_tree().change_scene_to_file("res://trainer_battle.tscn")
