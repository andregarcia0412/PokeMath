extends Control

func _ready() -> void:
	MusicManager.stop_music()
	var music = preload("res://audios/menu.mp3")
	MusicManager.play_music(music, 0.0)

func _on_play_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/conversation_screen.tscn")


func _on_exit_2_pressed() -> void:
	get_tree().quit()
