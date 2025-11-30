extends Node

@onready var player: CharacterBody2D = $Player
@onready var npc: Area2D = $NPC
@onready var npc_2: Area2D = $NPC2
@onready var npc_3: Area2D = $NPC3
@onready var dialogue_box: Node2D = $Dialogue_Box
@onready var battle_transition: Control = $Battle_Transition


func _ready() -> void:
	player.position = Vector2(1164, 1250)
	position_npcs()
	Global.is_inside_gym = true
	MusicManager.stop_music()
	
	var music = preload("res://audios/1-25. Pokémon Gym.mp3")
	MusicManager.play_music(music, 0.0)
	
func _process(delta: float) -> void:
	if not Global.npc1_defeated:
		npc_movement(npc, "Vamos duelar!", 3)
	if not Global.npc2_defeated:
		npc_movement(npc_2, "Duele comigo!", 5)
	if not Global.npc3_defeated:
		npc_movement(npc_3, "Vamos batalhar!", 7)
	
	if Input.is_action_just_pressed("enter") and Global.dialogue_box_open:
		Global.player_position = player.position
		dialogue_box.close()
		if npc.can_walk == false:
			Global.npc_number = 1
		elif npc_2.can_walk == false:
			Global.npc_number = 2
		elif npc_3.can_walk == false:
			Global.npc_number = 3
			
		get_tree().change_scene_to_file("res://scenes/battle_scene.tscn")

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	Global.is_inside_gym = false
	Global.player_position = Vector2(-1976.0, -1593.0)
	Global.is_inside_gym = false
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func position_npcs():
	npc.get_child(1).play("3-front_idle")
	npc_2.get_child(1).play("5-front_idle") #nao mudar
	npc_3.get_child(1).play("7-front_idle")

func _on_npc_walk_to_player() -> void:
	npc.walk_to(player.position, false)

func _on_npc_2_walk_to_player() -> void:
	npc_2.walk_to(player.position, true)

func _on_npc_3_walk_to_player() -> void:
	npc_3.walk_to(player.position, false)

func npc_movement(npc: Area2D, text: String, animation_number: int):
	
	if npc.can_walk:
		Global.dialogue_box_open = true
		if animation_number == 5:
			npc.walk_to(player.position, true)
			npc.get_child(1).flip_h = true
		else:
			npc.walk_to(player.position, false)
		if animation_number != 5:
			npc.get_child(1).flip_h = true
		npc.get_child(1).play(str(animation_number)+"-side")
	if npc.position.distance_to(player.position - Vector2(100.0, 0)) < 20 and animation_number != 5:
		Global.player_position = player.position
		dialogue_box.open_dialogue_box(text)
		npc.can_walk = false
	elif npc.position.distance_to(player.position + Vector2(100.0, 0)) < 20 and animation_number == 5:
		Global.player_position = player.position
		dialogue_box.open_dialogue_box(text)
		npc.can_walk = false
	
