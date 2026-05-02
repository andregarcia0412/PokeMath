
extends Node2D

var pokemon_scene = preload("res://scenes/pokemon.tscn")
var pokemon1
var pokemon2

var pokemon1_health := 100
var pokemon2_health := 100

var pokemon1_start_pos: Vector2
var pokemon2_start_pos: Vector2

@onready var label: Label = $Menu/Label
@onready var button: Button = $Menu/CenterContainer/GridContainer/Button
@onready var button_2: Button = $Menu/CenterContainer/GridContainer/Button2
@onready var button_3: Button = $Menu/CenterContainer/GridContainer/Button3
@onready var button_4: Button = $Menu/CenterContainer/GridContainer/Button4
@onready var progress_bar_p1: ProgressBar = $Menu/ProgressBarP1
@onready var progress_bar_p2: ProgressBar = $Menu/ProgressBarP2
@onready var p1_name: Label = $Menu/p1_name
@onready var p2_name: Label = $Menu/p2_name
@onready var battle_transition: Control = $Battle_Transition


var question_index: int
var answers_index := [1,2,3,4]

# Ajusta o tamanho da fonte e do botão para caber no GridContainer
func fit_button_text_to_container(button: Button, max_width: int, max_height: int, min_font_size := 12, max_font_size := 36) -> void:
	var font: Font = button.get_theme_font("font")
	var text: String = button.text
	var font_size := max_font_size
	var stylebox = button.get_theme_stylebox("normal")
	var padding = 0
	if stylebox:
		padding = stylebox.get_margin(0) + stylebox.get_margin(2) # 0=left, 2=right
	var available_width = max_width - padding
	var text_size = Vector2()
	while font_size >= min_font_size:
		text_size = font.get_string_size(text, HORIZONTAL_ALIGNMENT_CENTER, -1, font_size)
		if text_size.x <= available_width and text_size.y <= max_height:
			break
		font_size -= 1
	button.add_theme_font_size_override("font_size", font_size)
	button.custom_minimum_size = Vector2(text_size.x + padding, text_size.y + 8)

var pokemons = ["riolu", "ralts", "axew", "beelsprout", "vulpix", "sandile", "ponita", "pikachu", "exeggute", "eevee"]

var questions = [
	{
	"question": "Qual é o cardinal de {1, 2, 3, 4}?",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "2",
	"right_answer": "4"
},
{
	"question": "O conjunto {a, e, i, o, u} é:",
	"answer1": "Vazio",
	"answer2": "Finito",
	"answer3": "Infinito",
	"answer4": "Unitário",
	"right_answer": "Finito"
},
{
	"question": "O conjunto dos números pares menores que 10 é:",
	"answer1": "{2, 4, 6, 8}",
	"answer2": "{1, 3, 5, 7, 9}",
	"answer3": "{0, 2, 4, 6, 8}",
	"answer4": "{2, 4, 6, 8, 10}",
	"right_answer": "{2, 4, 6, 8}"
},
{
	"question": "O conjunto vazio é representado por:",
	"answer1": "{}",
	"answer2": "{0}",
	"answer3": "0",
	"answer4": "[]",
	"right_answer": "{}"
},
{
	"question": "Se A = {1,2,3} e B = {3,4,5}, A ∩ B é:",
	"answer1": "{1,2,3,4,5}",
	"answer2": "{3}",
	"answer3": "{1,2}",
	"answer4": "{4,5}",
	"right_answer": "{3}"
},
{
	"question": "Se A = {a,b,c} e B = {b,c,d}, A ∪ B é:",
	"answer1": "{a,b,c,d}",
	"answer2": "{b,c}",
	"answer3": "{a,d}",
	"answer4": "{a,b,c}",
	"right_answer": "{a,b,c,d}"
},
{
	"question": "Se A = {1,2,3} e B = {2,3,4}, quantos elementos tem A ∪ B?",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "2",
	"right_answer": "4"
},
{
	"question": "O conjunto das letras da palavra 'matemática' tem cardinal:",
	"answer1": "5",
	"answer2": "6",
	"answer3": "7",
	"answer4": "8",
	"right_answer": "6"
},
{
	"question": "Se A = {1,2,3,4} e B = {3,4,5,6}, quantos elementos tem A ∩ B?",
	"answer1": "1",
	"answer2": "2",
	"answer3": "3",
	"answer4": "4",
	"right_answer": "2"
},
{
	"question": "O Princípio da Inclusão diz que |A ∪ B| = |A| + |B| - ...?",
	"answer1": "|A ∩ B|",
	"answer2": "|A|",
	"answer3": "|B|",
	"answer4": "|A - B|",
	"right_answer": "|A ∩ B|"
},
{
	"question": "Se A = {1,2,3}, B = {3,4,5}, |A ∪ B| é:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "5"
},
{
	"question": "O conjunto das consoantes em 'pipa' é:",
	"answer1": "{p}",
	"answer2": "{p, p}",
	"answer3": "{p, i}",
	"answer4": "{i, a}",
	"right_answer": "{p}"
},
{
	"question": "O conjunto das letras de 'banana' tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "3"
},
{
	"question": "Se A = {1,2,3,4,5}, quantos subconjuntos tem A?",
	"answer1": "10",
	"answer2": "16",
	"answer3": "32",
	"answer4": "25",
	"right_answer": "32"
},
{
	"question": "O conjunto das raízes de x²-1=0 é:",
	"answer1": "{1, -1}",
	"answer2": "{0, 1}",
	"answer3": "{-1, 0, 1}",
	"answer4": "{1}",
	"right_answer": "{1, -1}"
},
{
	"question": "Se A = {a,b}, o conjunto das partes de A tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "4"
},
{
	"question": "O conjunto dos divisores de 6 é:",
	"answer1": "{1,2,3,6}",
	"answer2": "{2,3,6}",
	"answer3": "{1,2,3,4,5,6}",
	"answer4": "{1,3,6}",
	"right_answer": "{1,2,3,6}"
},
{
	"question": "Se A = {1,2,3}, B = {2,3,4}, |A ∩ B| é:",
	"answer1": "1",
	"answer2": "2",
	"answer3": "3",
	"answer4": "4",
	"right_answer": "2"
},
{
	"question": "O conjunto dos números naturais menores que 5 é:",
	"answer1": "{1,2,3,4,5}",
	"answer2": "{0,1,2,3,4}",
	"answer3": "{0,1,2,3,4,5}",
	"answer4": "{1,2,3,4}",
	"right_answer": "{0,1,2,3,4}"
},
{
	"question": "Se A = {1,2,3}, B = {3,4,5}, então |A ∪ B| - |A ∩ B| é:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "4"
},{
	"question": "Qual é o conjunto das letras da palavra 'livro'?",
	"answer1": "{l, i, v, r, o}",
	"answer2": "{l, i, v, o}",
	"answer3": "{l, v, r, o}",
	"answer4": "{l, i, r, o}",
	"right_answer": "{l, i, v, r, o}"
},
{
	"question": "O conjunto dos números ímpares menores que 10 é:",
	"answer1": "{1, 3, 5, 7, 9}",
	"answer2": "{2, 4, 6, 8}",
	"answer3": "{1, 2, 3, 4, 5}",
	"answer4": "{3, 5, 7, 9}",
	"right_answer": "{1, 3, 5, 7, 9}"
},
{
	"question": "O conjunto das consoantes em 'bola' é:",
	"answer1": "{b, l}",
	"answer2": "{b, o, l, a}",
	"answer3": "{b, l, a}",
	"answer4": "{b, o, l}",
	"right_answer": "{b, l}"
},
{
	"question": "O conjunto das vogais em 'universo' é:",
	"answer1": "{u, i, e, o}",
	"answer2": "{u, n, i, v, e, r, s, o}",
	"answer3": "{u, i, e, r, o}",
	"answer4": "{u, i, e, s, o}",
	"right_answer": "{u, i, e, o}"
},
{
	"question": "O conjunto dos divisores de 8 é:",
	"answer1": "{1, 2, 4, 8}",
	"answer2": "{2, 4, 8}",
	"answer3": "{1, 2, 8}",
	"answer4": "{1, 4, 8}",
	"right_answer": "{1, 2, 4, 8}"
},
{
	"question": "O conjunto das letras de 'copo' tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "2",
	"right_answer": "4"
},
{
	"question": "Se A = {2, 4, 6} e B = {4, 6, 8}, A ∩ B é:",
	"answer1": "{2, 4, 6, 8}",
	"answer2": "{4, 6}",
	"answer3": "{2, 8}",
	"answer4": "{6, 8}",
	"right_answer": "{4, 6}"
},
{
	"question": "Se A = {1, 2, 3} e B = {4, 5, 6}, A ∩ B é:",
	"answer1": "{1, 2, 3, 4, 5, 6}",
	"answer2": "{}",
	"answer3": "{1, 2, 3}",
	"answer4": "{4, 5, 6}",
	"right_answer": "{}"
},
{
	"question": "O conjunto das letras de 'arara' é:",
	"answer1": "{a, r}",
	"answer2": "{a, r, r, a}",
	"answer3": "{a, r, a, r, a}",
	"answer4": "{a, r, a}",
	"right_answer": "{a, r}"
},
{
	"question": "O conjunto dos múltiplos de 3 menores que 10 é:",
	"answer1": "{3, 6, 9}",
	"answer2": "{3, 6, 9, 12}",
	"answer3": "{1, 3, 6, 9}",
	"answer4": "{3, 9}",
	"right_answer": "{3, 6, 9}"
},
{
	"question": "O conjunto das letras de 'sol' tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "3"
},
{
	"question": "Se A = {a, b, c}, quantos subconjuntos tem A?",
	"answer1": "6",
	"answer2": "8",
	"answer3": "9",
	"answer4": "7",
	"right_answer": "8"
},
{
	"question": "O conjunto dos divisores de 10 é:",
	"answer1": "{1, 2, 5, 10}",
	"answer2": "{2, 5, 10}",
	"answer3": "{1, 5, 10}",
	"answer4": "{1, 2, 10}",
	"right_answer": "{1, 2, 5, 10}"
},
{
	"question": "O conjunto das letras de 'teto' é:",
	"answer1": "{t, e, o}",
	"answer2": "{t, e, t, o}",
	"answer3": "{t, e, t}",
	"answer4": "{t, o, e}",
	"right_answer": "{t, e, o}"
},
{
	"question": "O conjunto dos números naturais menores que 3 é:",
	"answer1": "{0, 1, 2}",
	"answer2": "{1, 2, 3}",
	"answer3": "{1, 2}",
	"answer4": "{0, 1, 2, 3}",
	"right_answer": "{0, 1, 2}"
},
{
	"question": "O conjunto das letras de 'dado' tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "2"
},
{
	"question": "Se A = {1, 2, 3, 4}, quantos subconjuntos tem A?",
	"answer1": "8",
	"answer2": "16",
	"answer3": "12",
	"answer4": "10",
	"right_answer": "16"
},
{
	"question": "O conjunto dos divisores de 12 é:",
	"answer1": "{1, 2, 3, 4, 6, 12}",
	"answer2": "{2, 3, 4, 6, 12}",
	"answer3": "{1, 3, 6, 12}",
	"answer4": "{1, 2, 4, 12}",
	"right_answer": "{1, 2, 3, 4, 6, 12}"
},
{
	"question": "O conjunto das letras de 'foca' é:",
	"answer1": "{f, o, c, a}",
	"answer2": "{f, o, a}",
	"answer3": "{f, c, a}",
	"answer4": "{f, o, c}",
	"right_answer": "{f, o, c, a}"
},
{
	"question": "O conjunto dos múltiplos de 2 menores que 10 é:",
	"answer1": "{2, 4, 6, 8}",
	"answer2": "{2, 4, 6, 8, 10}",
	"answer3": "{2, 4, 8}",
	"answer4": "{2, 6, 8}",
	"right_answer": "{2, 4, 6, 8}"
},
{
	"question": "O conjunto das letras de 'gato' tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "2",
	"right_answer": "4"
},
{
	"question": "Se A = {1, 3, 5}, B = {2, 4, 6}, A ∪ B é:",
	"answer1": "{1, 2, 3, 4, 5, 6}",
	"answer2": "{1, 3, 5, 2, 4, 6}",
	"answer3": "{1, 2, 3, 4, 5}",
	"answer4": "{2, 4, 6}",
	"right_answer": "{1, 2, 3, 4, 5, 6}"
},
{
	"question": "O conjunto das letras de 'pato' é:",
	"answer1": "{p, a, t, o}",
	"answer2": "{p, t, o}",
	"answer3": "{p, a, o}",
	"answer4": "{p, a, t}",
	"right_answer": "{p, a, t, o}"
},
{
	"question": "O conjunto dos divisores de 9 é:",
	"answer1": "{1, 3, 9}",
	"answer2": "{1, 9}",
	"answer3": "{3, 9}",
	"answer4": "{1, 2, 3, 9}",
	"right_answer": "{1, 3, 9}"
},
{
	"question": "O conjunto das letras de 'mala' tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "3"
},
{
	"question": "Se A = {2, 4, 6, 8}, quantos subconjuntos tem A?",
	"answer1": "8",
	"answer2": "12",
	"answer3": "16",
	"answer4": "10",
	"right_answer": "16"
},
{
	"question": "O conjunto dos múltiplos de 5 menores que 20 é:",
	"answer1": "{5, 10, 15}",
	"answer2": "{5, 10, 15, 20}",
	"answer3": "{5, 15, 20}",
	"answer4": "{5, 10, 20}",
	"right_answer": "{5, 10, 15}"
},
{
	"question": "O conjunto das letras de 'bala' é:",
	"answer1": "{b, a, l}",
	"answer2": "{b, a, l, a}",
	"answer3": "{b, l, a}",
	"answer4": "{b, a, l, b}",
	"right_answer": "{b, a, l}"
},
{
	"question": "O conjunto dos divisores de 15 é:",
	"answer1": "{1, 3, 5, 15}",
	"answer2": "{1, 5, 15}",
	"answer3": "{3, 5, 15}",
	"answer4": "{1, 3, 15}",
	"right_answer": "{1, 3, 5, 15}"
},
{
	"question": "O conjunto das letras de 'casa' tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "3"
},
{
	"question": "Se A = {1, 2, 3, 4, 5, 6}, quantos subconjuntos tem A?",
	"answer1": "32",
	"answer2": "64",
	"answer3": "16",
	"answer4": "12",
	"right_answer": "64"
},
{
	"question": "O conjunto dos múltiplos de 4 menores que 20 é:",
	"answer1": "{4, 8, 12, 16}",
	"answer2": "{4, 8, 12, 16, 20}",
	"answer3": "{4, 8, 12, 20}",
	"answer4": "{4, 8, 16, 20}",
	"right_answer": "{4, 8, 12, 16}"
},
{
	"question": "O conjunto das letras de 'pipa' é:",
	"answer1": "{p, i, a}",
	"answer2": "{p, i, p, a}",
	"answer3": "{p, a, i}",
	"answer4": "{p, i, p}",
	"right_answer": "{p, i, a}"
},
{
	"question": "O conjunto dos divisores de 7 é:",
	"answer1": "{1, 7}",
	"answer2": "{1, 2, 7}",
	"answer3": "{7}",
	"answer4": "{1, 2, 3, 7}",
	"right_answer": "{1, 7}"
}
]

var positions = [
	{
	"riolu_back_position":Vector2(325, 365),
	"riolu_front_position":Vector2(850,180),
	"ralts_back_position":Vector2(325, 380),
	"ralts_front_position":Vector2(850, 200),
	"axew_back_position":Vector2(325, 370),
	"axew_front_position":Vector2(850, 190),
	"exeggute_front_position":Vector2(850,190),
	"eevee_front_position":Vector2(850,190),
	"sandile_front_position":Vector2(850,210),
	"ponita_front_position":Vector2(850, 200),
	"vulpix_front_position":Vector2(850, 180),
	"beelsprout_front_position":Vector2(850,180),
	"pikachu_front_position":Vector2(850,180)
	}
]

func _ready() -> void:
	MusicManager.stop_music()
	load_question()
	update_progress_bar()
	load_pokemons()
	
	var my_music = preload("res://audios/Pokemon Battle music.wav")
	MusicManager.play_music(my_music, 0.0)

func load_pokemons():
	pokemon1 = pokemon_scene.instantiate()
	pokemon2 = pokemon_scene.instantiate()
	add_child(pokemon1)
	add_child(pokemon2)
	pokemon1.get_child(0).play(Global.pokename + "_back")
	pokemon2.get_child(0).play(pokemons[randi_range(0, 9)] + "_front")
	
	var pokemon1_name = pokemon1.pokemon_name
	var pokemon2_name = pokemon2.pokemon_name
	var text_pokemon1_name = pokemon1_name
	var text_pokemon2_name = pokemon2_name
	text_pokemon1_name[0] = pokemon1_name[0].to_upper()
	text_pokemon2_name[0] = pokemon2_name[0].to_upper()
	
	p1_name.text = text_pokemon1_name
	p2_name.text = text_pokemon2_name
	
	pokemon1.position = positions[0][pokemon1_name + "_back_position"]
	pokemon2.position = positions[0][pokemon2_name + "_front_position"]
	
	pokemon1_start_pos = pokemon1.position
	pokemon2_start_pos = pokemon2.position
	

func load_question():
	randomize()
	answers_index.shuffle()
	question_index = randi_range(0, questions.size() - 1)

	label.text = questions[question_index]["question"]
	var answers = [
		questions[question_index]["answer" + str(answers_index[0])],
		questions[question_index]["answer" + str(answers_index[1])],
		questions[question_index]["answer" + str(answers_index[2])],
		questions[question_index]["answer" + str(answers_index[3])]
	]
	var buttons = [button, button_2, button_3, button_4]

	# Obter o tamanho máximo do botão a partir do GridContainer
	var grid = button.get_parent()
	var max_width = grid.size.x / grid.columns - grid.get_theme_constant("h_separation")
	var max_height = grid.size.y / 2 - grid.get_theme_constant("v_separation")

	for i in range(4):
		buttons[i].text = answers[i]
		fit_button_text_to_container(buttons[i], max_width, max_height)

func on_player_answered(button_text:String):
	set_buttons_disabled(true)
	
	var player_correct = (button_text == questions[question_index]["right_answer"])
	
	if player_correct:
		var tween = create_tween()
		tween.set_parallel(false)
		
		tween.tween_property(pokemon1, "position", pokemon2_start_pos, 0.3)\
			.set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			
		tween.tween_property(pokemon1, "position", pokemon1_start_pos, 0.3)\
			.set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
		
		await tween.finished
		
		pokemon2_health -= 20
		update_progress_bar()
		
		if pokemon2_health <= 0:
			if not Global.is_leader and not Global.is_leader2:
				match Global.npc_number:
					1: Global.npc1_defeated = true
					2: Global.npc2_defeated = true
					3: Global.npc3_defeated = true
				Global.level += 1 
				on_battle_end()
				return

		if Global.is_leader2:
			if pokemon2_health <= 0:
				MusicManager.stop_music()
				get_tree().change_scene_to_file("res://conversation_win.tscn")
				return
				
		if Global.is_leader:
			if pokemon2_health <= 0:
				MusicManager.stop_music()
				Global.is_leader = false
				Global.leader_defeated = true
				Global.has_key = true
				on_battle_end()
				Global.is_inside_gym = false
				Global.level += 1 
				return
		
	
	randomize()
	var rng := randi_range(1, 4)
	if rng != 3:
		await get_tree().create_timer(1.0).timeout
		await pokemon2_attack()
		update_progress_bar()

	if pokemon1_health <= 0:
		MusicManager.stop_music()
		get_tree().change_scene_to_file("res://scenes/lose.tscn")
		return

	load_question()
	set_buttons_disabled(false)
	
	
	update_progress_bar()
	
	if pokemon1_health <= 0:
		on_battle_end()
		
	load_question()
		
func update_progress_bar():
	progress_bar_p1.value = pokemon1_health
	progress_bar_p2.value = pokemon2_health

func pokemon2_attack():
	var tween = create_tween()
	tween.set_parallel(false)
		
	tween.tween_property(pokemon2, "position", pokemon1_start_pos, 0.3)\
		.set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			
	tween.tween_property(pokemon2, "position", pokemon2_start_pos, 0.3)\
		.set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)

	await tween.finished
		
	pokemon1_health -= 20

func on_battle_end():
	battle_transition.visible = true
	if Global.is_inside_gym:
		battle_transition.play_end_transition(func(): get_tree().change_scene_to_file("res://gym.tscn"))
	else:
		battle_transition.play_end_transition(func(): get_tree().change_scene_to_file("res://scenes/main.tscn"))

func set_buttons_disabled(disabled: bool):
	button.disabled = disabled
	button_2.disabled = disabled
	button_3.disabled = disabled
	button_4.disabled = disabled

func _on_button_pressed() -> void:
	on_player_answered($Menu/CenterContainer/GridContainer/Button.text)


func _on_button_2_pressed() -> void:
	on_player_answered($Menu/CenterContainer/GridContainer/Button2.text)


func _on_button_3_pressed() -> void:
	on_player_answered($Menu/CenterContainer/GridContainer/Button3.text)


func _on_button_4_pressed() -> void:
	on_player_answered($Menu/CenterContainer/GridContainer/Button4.text)
