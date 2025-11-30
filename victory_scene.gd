extends Control


func _ready() -> void:
	MusicManager.stop_music()
	var music = preload("res://audios/2-17. Ending Theme.mp3")
	MusicManager.play_music(music, 0.0)
	


func _on_menu_2_pressed() -> void:
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/start-screen.tscn")


func _on_exit_2_pressed() -> void:
	get_tree().quit()
