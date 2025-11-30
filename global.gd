extends Node

var is_customization_screen := true
var animation_number := 1
var nome : String
var pokename: String
var player_position := Vector2(534.0, 543.0)
var is_inside_gym := false
var has_key := false
var dialogue_box_open := false
var npc_number: int
var npc1_defeated := false
var npc2_defeated := false
var npc3_defeated := false
var leader_defeated := false
var is_first_time := true
var opposing_pokemon : String
var is_leader := false
var is_leader2 := false
var level := 0


func reset_game():
	is_customization_screen = true
	animation_number = 1
	nome = ""
	pokename = ""
	player_position = Vector2(534.0, 543.0)
	is_inside_gym = false
	has_key = false
	dialogue_box_open = false
	npc_number = 0
	npc1_defeated = false
	npc2_defeated = false
	npc3_defeated = false
	leader_defeated = false
	is_first_time = true
	opposing_pokemon = ""
	is_leader = false
	is_leader2 = false
