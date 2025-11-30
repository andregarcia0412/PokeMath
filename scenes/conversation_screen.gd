extends Node

var i = 0
var nome
@onready var conversation_1: Label = $conversation1
@onready var textbox: LineEdit = $"custom-name"

func _ready() -> void:
	var my_music = preload("res://audios/1-07. Professor Oak.mp3")
	MusicManager.play_music(my_music, 0.0)


func _process(delta):
	if(Input.is_action_just_pressed("enter")):
		if i == 7 and not textbox.text:
			pass
		else:
			i += 1
		
		if i == 1:
			conversation_1.text = "Boas vindas ao mundo de Pokemath!"
			conversation_1.position = Vector2(94, 510)
		if i == 2:
			conversation_1.text = "Meu nome é Dimitri."
			conversation_1.position = Vector2(94, 510)
		if i == 3:
			conversation_1.text = "Mas normalmente me chamam de PROFESSOR."
			conversation_1.position = Vector2(94, 510)
		if i == 4:
			conversation_1.text = "Este novo mundo é maravilhoso: cheio de novidades \ne conhecimento"
			conversation_1.position = Vector2(94, 510)
		if i == 5:
			conversation_1.text = "Chegue nos ginásios e derrote os treinadores \npara se tornar o mais forte!"
			conversation_1.position = Vector2(94, 510)
		if i == 6:
			conversation_1.text = "Antes de iniciarmos, me conte um pouco \nsobre você."
			conversation_1.position = Vector2(94, 510)
		if i == 7:
			conversation_1.text = "Qual é o seu nome?"
			textbox.show()
			textbox.grab_focus()
			conversation_1.position = Vector2(94, 510)
		elif i == 8:
				Global.nome = textbox.text
				get_tree().change_scene_to_file("res://scenes/player_customization.tscn")
				
				
