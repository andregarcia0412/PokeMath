extends Node

@onready var dialogue_box: Node2D = $Dialogue_Box
@onready var player: CharacterBody2D = $Player
@onready var snorlax: Area2D = $Area2D
@onready var colision_snorlax: TileMapLayer = $chao/cidade/snorlax

func _ready() -> void:
	Global.is_customization_screen = false
	player._movement(1)
	if Global.is_first_time:
		dialogue_box.open_dialogue_box("Bem vindo ao Pokemath, pressione W A S D para se mover e enter para confirmar!\nAche pokemons nas moitas e derrote-os para ganhar níveis!")
		Global.is_first_time = false
	if Global.has_key and snorlax:
		snorlax.queue_free()
		colision_snorlax.collision_enabled = false
		colision_snorlax.hide()
	
	var my_music = preload("res://audios/1-04. Game Tutorial.mp3")
	MusicManager.play_music(my_music, 0.0)
	
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("enter") and Global.dialogue_box_open:
		dialogue_box.close()
	
	
	
func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if not Global.has_key:
		dialogue_box.open_dialogue_box("Snorlax está dormindo, derrote o ginásio para conseguir a flauta para acordá-lo!")

func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	dialogue_box.open_dialogue_box("Bem vindo à cidade de Pinhaluz!")

func _on_area_2d_3_body_entered(body: CharacterBody2D) -> void:
	Global.is_inside_gym = true
	get_tree().change_scene_to_file("res://scenes/joyhouse.tscn")

func _on_area_2d_4_body_entered(body: CharacterBody2D) -> void:
	Global.is_inside_gym = true
	get_tree().change_scene_to_file("res://gym_2.tscn")

func _on_area_2d_5_body_entered(body: CharacterBody2D) -> void:
	player.position = Vector2(3749, -4942)


func _on_placa_2_body_entered(body: CharacterBody2D) -> void:
	dialogue_box.open_dialogue_box("Siga o caminho de pedra para a cidade de Pinhaluz")


func _on_placa_4_body_entered(body: Node2D) -> void:
	dialogue_box.open_dialogue_box("Siga o caminho de pedra para chegar a vila do brejo!")

func _on_placa_5_body_entered(body: Node2D) -> void:
	dialogue_box.open_dialogue_box("Entre no barco pra viajar para a vila do brejo")

func _on_placa_6_body_entered(body: Node2D) -> void:
	dialogue_box.open_dialogue_box("Entre no ginasio acima para batalhar com o mestre pokemon da vila do brejo!")


func _on_placa_3_body_entered(body: Node2D) -> void:
	dialogue_box.open_dialogue_box("Entre no ginasio acima para batalhar com o mestre pokemon de Pinhaluz!")
