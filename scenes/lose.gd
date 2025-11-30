extends Control

func _ready() -> void:
	$AudioStreamPlayer2D.play()


func _on_audio_stream_player_2d_finished() -> void:
	get_tree().create_timer(1.0).timeout
	Global.player_position = Vector2(-740, - 1400)
	Global.is_inside_gym = false
	get_tree().change_scene_to_file("res://scenes/main.tscn")
