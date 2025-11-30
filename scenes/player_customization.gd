extends Node

@onready var player = $Player 
@onready var show_name = $show_name

func _ready() -> void:
	Global.is_customization_screen = true
	player.scale = Vector2(8,8)
	
	

func _process(delta: float) -> void:
	player.get_child(0).play(str(Global.animation_number)+"-front")
	player.get_child(0).flip_h = true
	show_name.text = Global.nome

func _on_arrow_right_pressed() -> void:
	if Global.animation_number < 11:
		Global.animation_number += 1

func _on_arrow_left_pressed() -> void:
	if Global.animation_number > 0:
		Global.animation_number -= 1

func _on_randomize_pressed() -> void:
	Global.animation_number = randi_range(0,11)
	randomize()


func _on_select_pressed() -> void:
	Global.is_customization_screen = false
	get_tree().change_scene_to_file("res://choose_pokemon.tscn")
