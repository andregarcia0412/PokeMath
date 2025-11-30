extends Node

var i = 0
@onready var talk = $talk

func _ready() -> void:
	var music = preload("res://audios/1-27. Battle! (Gym Leader).mp3")
	MusicManager.play_music(music, 0.0)


func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("enter")):
		i += 1
	
	if i == 1:
		talk.text = "Eu não sou como os outros e aqui você será \nderrotado!"
		talk.position = Vector2(94, 510)
	if i == 2:
		talk.text = "Você não irá se tornar o mais forte se não passar \npor mim!"
		talk.position = Vector2(94, 510)
	if i == 3:
		talk.text = "Duele comigo e vença se for capaz de responder \nminhas perguntas!"
		talk.position = Vector2(94, 510)
	if i == 4:
		Global.is_leader2 = true
		get_tree().change_scene_to_file("res://scenes/battle_scene.tscn")
