extends Node

func _ready() -> void:
	var music = preload("res://audios/1-25. Pokémon Gym.mp3")
	MusicManager.play_music(music, 0.0)

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	Global.player_position = Vector2(4200, -6331.0)
	get_tree().change_scene_to_file("res://scenes/main.tscn")
