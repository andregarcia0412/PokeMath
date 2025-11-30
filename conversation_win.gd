extends Node

var i = 0
@onready var conversation_1: Label = $conversation1

func _ready() -> void:
	MusicManager.stop_music()
	var music = preload("res://audios/1-72. Hall of Fame.mp3")
	MusicManager.play_music(music, 0.0)

func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("enter")):
		i += 1
	
	if i == 1:
		conversation_1.text = "Sinto muito orgulho de ter visto seu \nprogresso durante essa jornada."
		conversation_1.position = Vector2(94, 510)
	if i == 2:
		conversation_1.text = "Fiquei feliz em saber que você aplicou os seus \nconhecimentos aqui!"
		conversation_1.position = Vector2(94, 510)
	if i == 3:
		conversation_1.text = "Mas lembre-se: até os mais fortes têm coisas para \naprender."
		conversation_1.position = Vector2(94, 510)
	if i == 4:
		conversation_1.text = "Espero que você continue aprendendo e \naplicando seus conhecimentos!"
		conversation_1.position = Vector2(94, 510)
	if i == 5:
		conversation_1.text = "Nos vemos por aí, " + Global.nome + "!"
		conversation_1.position = Vector2(94, 510)
	if i == 6:
		get_tree().change_scene_to_file("res://victory_scene.tscn")
