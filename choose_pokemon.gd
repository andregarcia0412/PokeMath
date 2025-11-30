extends Node

var pokemon_scene = preload("res://scenes/pokemon.tscn")
var riolu
var axew
var ralts

func _ready() -> void:
	riolu = pokemon_scene.instantiate()
	axew = pokemon_scene.instantiate()
	ralts = pokemon_scene.instantiate()
	add_child(riolu)
	add_child(axew)
	add_child(ralts)
	riolu.get_child(0).play("riolu_front")
	axew.get_child(0).play("axew_front")
	ralts.get_child(0).play("ralts_front")
	
	riolu.position = Vector2(240,330)
	axew.position = Vector2(590, 330)
	ralts.position = Vector2(940,330)


func _on_select_1_pressed() -> void:
	Global.pokename = "riolu"
	riolu.get_child(0).show()
	axew.get_child(0).hide()
	ralts.get_child(0).hide()


func _on_select_2_pressed() -> void:
	Global.pokename = "axew"
	axew.get_child(0).show()
	riolu.get_child(0).hide()
	ralts.get_child(0).hide()


func _on_select_3_pressed() -> void:
	Global.pokename = "ralts"
	ralts.get_child(0).show()
	riolu.get_child(0).hide()
	axew.get_child(0).hide()


func _on_select_pressed() -> void:
	if Global.pokename != "":
		print(Global.pokename)
		get_tree().change_scene_to_file("res://scenes/main.tscn")
		MusicManager.stop_music()
