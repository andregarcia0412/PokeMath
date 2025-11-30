extends Node

var i = 0
@onready var talk = $talk

func _ready() -> void:
	MusicManager.stop_music()
	var my_music = preload("res://audios/1-27. Battle! (Gym Leader).mp3")
	MusicManager.play_music(my_music, 0.0)
	

func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("enter")):
		i += 1
	
	if i == 1:
		talk.text = "Mas eu não estou aqui pra ficar de conversinha"
		talk.position = Vector2(94, 510)
	if i == 2:
		talk.text = "Eu sou o líder desse ginásio e te desafio \npara um duelo!"
		talk.position = Vector2(94, 510)
	if i == 3:
		talk.text = "Se você for capaz de responder minhas perguntas,\nme enfrente!"
		talk.position = Vector2(94, 510)
		
	if i == 4:
		get_tree().change_scene_to_file("res://scenes/battle_scene.tscn")
