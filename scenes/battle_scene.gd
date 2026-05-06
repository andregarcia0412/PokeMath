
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
var answer_button_size := Vector2.ZERO

# Ajusta o tamanho da fonte e do botão para caber no GridContainer
func fit_button_text_to_container(button: Button, max_width: float, max_height: float, min_font_size := 12, max_font_size := 36) -> void:
	var fixed_size = answer_button_size
	if fixed_size == Vector2.ZERO:
		fixed_size = Vector2(max_width, max_height)
	
	var buttons: Array[Button] = []
	for child in button.get_parent().get_children():
		if child is Button:
			buttons.append(child)
	
	var font_size := max_font_size
	while font_size > min_font_size:
		var all_answers_fit := true
		for answer_button in buttons:
			var font: Font = answer_button.get_theme_font("font")
			if font == null:
				continue
			
			var answer_text := answer_button.text
			if answer_text.is_empty() and answer_button.has_meta("answer_text"):
				answer_text = str(answer_button.get_meta("answer_text"))
			
			var stylebox = answer_button.get_theme_stylebox("normal")
			var horizontal_padding := 0.0
			var vertical_padding := 0.0
			if stylebox:
				horizontal_padding = stylebox.get_margin(SIDE_LEFT) + stylebox.get_margin(SIDE_RIGHT)
				vertical_padding = stylebox.get_margin(SIDE_TOP) + stylebox.get_margin(SIDE_BOTTOM)
			
			var available_width = max(1.0, fixed_size.x - horizontal_padding)
			var available_height = max(1.0, fixed_size.y - vertical_padding)
			var text_size = font.get_multiline_string_size(answer_text, HORIZONTAL_ALIGNMENT_CENTER, available_width, font_size)
			
			if text_size.x > available_width or text_size.y > available_height:
				all_answers_fit = false
				break
		
		if all_answers_fit:
			break
		font_size -= 1
	
	for answer_button in buttons:
		var answer_text := answer_button.text
		if answer_text.is_empty() and answer_button.has_meta("answer_text"):
			answer_text = str(answer_button.get_meta("answer_text"))
		
		answer_button.set_meta("answer_text", answer_text)
		answer_button.text = ""
		answer_button.custom_minimum_size = fixed_size
		answer_button.size = fixed_size
		
		var stylebox = answer_button.get_theme_stylebox("normal")
		var left_padding := 0.0
		var top_padding := 0.0
		var right_padding := 0.0
		var bottom_padding := 0.0
		if stylebox:
			left_padding = stylebox.get_margin(SIDE_LEFT)
			top_padding = stylebox.get_margin(SIDE_TOP)
			right_padding = stylebox.get_margin(SIDE_RIGHT)
			bottom_padding = stylebox.get_margin(SIDE_BOTTOM)
		
		var answer_label = answer_button.get_node_or_null("AnswerLabel") as Label
		if answer_label == null:
			answer_label = Label.new()
			answer_label.name = "AnswerLabel"
			answer_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
			answer_label.set_anchors_preset(Control.PRESET_FULL_RECT)
			answer_button.add_child(answer_label)
		
		answer_label.offset_left = left_padding
		answer_label.offset_top = top_padding
		answer_label.offset_right = -right_padding
		answer_label.offset_bottom = -bottom_padding
		answer_label.text = answer_text
		answer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		answer_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		answer_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		answer_label.clip_text = true
		answer_label.add_theme_font_override("font", answer_button.get_theme_font("font"))
		answer_label.add_theme_font_size_override("font_size", font_size)
		answer_label.add_theme_color_override("font_color", answer_button.get_theme_color("font_color"))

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
	"right_answer": "3"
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
	"right_answer": "3"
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
},
{
	"question": "Em uma turma, 18 gostam de A, 12 de B e 5 de ambos. Quantos gostam de A ou B?",
	"answer1": "25",
	"answer2": "30",
	"answer3": "35",
	"answer4": "20",
	"right_answer": "25"
},
{
	"question": "Dos 40 alunos, 22 gostam de futebol, 15 de vôlei e 8 de ambos. Quantos não gostam de nenhum?",
	"answer1": "11",
	"answer2": "8",
	"answer3": "5",
	"answer4": "19",
	"right_answer": "11"
},
{
	"question": "Se |A|=20, |B|=14 e |A ∪ B|=28, quanto vale |A ∩ B|?",
	"answer1": "6",
	"answer2": "8",
	"answer3": "10",
	"answer4": "14",
	"right_answer": "6"
},
{
	"question": "Em uma pesquisa, 30 leem jornal, 25 leem revista e 12 leem ambos. Quantos leem só jornal?",
	"answer1": "18",
	"answer2": "13",
	"answer3": "43",
	"answer4": "12",
	"right_answer": "18"
},
{
	"question": "Em um grupo, 16 falam inglês, 10 espanhol e 4 ambos. Quantos falam só espanhol?",
	"answer1": "6",
	"answer2": "10",
	"answer3": "14",
	"answer4": "20",
	"right_answer": "6"
},
{
	"question": "Se 9 estão só em A, 7 só em B e 3 em A ∩ B, quantos estão em A ∪ B?",
	"answer1": "19",
	"answer2": "16",
	"answer3": "12",
	"answer4": "22",
	"right_answer": "19"
},
{
	"question": "Numa sala com 35 alunos, 20 gostam de Matemática e 18 de Física. Se 8 gostam de ambas, quantos gostam de pelo menos uma?",
	"answer1": "30",
	"answer2": "38",
	"answer3": "27",
	"answer4": "10",
	"right_answer": "30"
},
{
	"question": "Se |A ∪ B|=45, |A|=28 e |A ∩ B|=10, quanto vale |B|?",
	"answer1": "27",
	"answer2": "17",
	"answer3": "35",
	"answer4": "18",
	"right_answer": "27"
},
{
	"question": "Em uma turma, 14 gostam só de xadrez, 9 só de dama e 6 dos dois. Quantos gostam de xadrez?",
	"answer1": "20",
	"answer2": "14",
	"answer3": "23",
	"answer4": "29",
	"right_answer": "20"
},
{
	"question": "De 50 pessoas, 24 usam app A, 21 usam app B e 9 usam ambos. Quantas usam exatamente um app?",
	"answer1": "27",
	"answer2": "36",
	"answer3": "45",
	"answer4": "18",
	"right_answer": "27"
},
{
	"question": "Qual é o cardinal do conjunto vazio?",
	"answer1": "1",
	"answer2": "0",
	"answer3": "Infinito",
	"answer4": "Não existe",
	"right_answer": "0"
},
{
	"question": "Se A = {x | x é um número primo menor que 10}, qual é o cardinal de A?",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "4"
},
{
	"question": "Em um grupo de 50 pessoas, 30 gostam de maçã e 25 gostam de banana. Se 10 gostam de ambas, quantas não gostam de nenhuma das duas?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "0",
	"right_answer": "5"
},
{
	"question": "Se |A| = 15, |B| = 20 e |A ∪ B| = 30, qual é o valor de |A ∩ B|?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "35",
	"right_answer": "5"
},
{
	"question": "Em uma escola, 40 alunos jogam futebol, 30 jogam basquete e 15 jogam ambos. Quantos alunos jogam apenas basquete?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "30",
	"answer4": "25",
	"right_answer": "15"
},
{
	"question": "O conjunto das vogais da palavra 'matemática' tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "3"
},
{
	"question": "Se 12 pessoas falam francês, 15 falam alemão e 6 falam ambos, quantas pessoas falam pelo menos um dos idiomas?",
	"answer1": "27",
	"answer2": "21",
	"answer3": "18",
	"answer4": "15",
	"right_answer": "21"
},
{
	"question": "Uma pesquisa ouviu 100 pessoas: 60 assistem ao canal A, 40 ao B e 20 a nenhum. Quantas assistem aos dois canais?",
	"answer1": "10",
	"answer2": "20",
	"answer3": "30",
	"answer4": "40",
	"right_answer": "20"
},
{
	"question": "Quantos elementos tem o conjunto das partes de um conjunto com 3 elementos?",
	"answer1": "6",
	"answer2": "8",
	"answer3": "9",
	"answer4": "12",
	"right_answer": "8"
},
{
	"question": "Em uma turma de 30 alunos, 18 estudam inglês, 12 espanhol e 5 não estudam nenhum dos dois. Quantos estudam apenas inglês?",
	"answer1": "18",
	"answer2": "13",
	"answer3": "10",
	"answer4": "5",
	"right_answer": "13"
},
{
	"question": "Qual é o cardinal do conjunto dos dias da semana que começam com a letra 'S'?",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "1",
	"right_answer": "3"
},
{
	"question": "Se |A| = 25, |B| = 15 e |A ∪ B| = 35, qual é o valor de |A ∩ B|?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "20",
	"right_answer": "5"
},
{
	"question": "Qual é o cardinal do conjunto das letras da palavra 'abracadabra'?",
	"answer1": "11",
	"answer2": "5",
	"answer3": "4",
	"answer4": "6",
	"right_answer": "5"
},
{
	"question": "De 60 pessoas, 40 gostam de rock, 30 de pop e 10 de nenhum. Quantas gostam de ambos?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "20",
	"answer4": "30",
	"right_answer": "20"
},
{
	"question": "Qual é o cardinal do conjunto das partes do conjunto {0, 1}?",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "8",
	"right_answer": "4"
},
{
	"question": "Qual é o cardinal do conjunto dos números primos menores que 15?",
	"answer1": "5",
	"answer2": "6",
	"answer3": "7",
	"answer4": "8",
	"right_answer": "6"
},
{
	"question": "Dos 100 alunos, 50 cursam Matemática, 40 História e 20 cursam ambos. Quantos cursam apenas Matemática?",
	"answer1": "20",
	"answer2": "30",
	"answer3": "40",
	"answer4": "50",
	"right_answer": "30"
},
{
	"question": "Se |A ∪ B| = 50, |A| = 30 e |A ∩ B| = 10, qual é o valor de |B|?",
	"answer1": "20",
	"answer2": "30",
	"answer3": "40",
	"answer4": "50",
	"right_answer": "30"
},
{
	"question": "Se A = {1, 2, 3} e B = {2, 3, 4}, qual é o conjunto A - B?",
	"answer1": "{1}",
	"answer2": "{4}",
	"answer3": "{1, 4}",
	"answer4": "{2, 3}",
	"right_answer": "{1}"
},
{
	"question": "Se 30 tocam violão, 20 tocam piano e 5 tocam ambos, quantos tocam pelo menos um desses instrumentos?",
	"answer1": "45",
	"answer2": "50",
	"answer3": "55",
	"answer4": "40",
	"right_answer": "45"
},
{
	"question": "Se um conjunto possui 5 elementos, quantos subconjuntos ele tem?",
	"answer1": "10",
	"answer2": "16",
	"answer3": "25",
	"answer4": "32",
	"right_answer": "32"
},
{
	"question": "Qual é o cardinal do conjunto dos meses do ano que possuem exatamente 31 dias?",
	"answer1": "5",
	"answer2": "6",
	"answer3": "7",
	"answer4": "8",
	"right_answer": "7"
},
{
	"question": "Qual é a interseção entre o conjunto dos números pares e o conjunto dos números ímpares?",
	"answer1": "{0}",
	"answer2": "{}",
	"answer3": "{1, 2}",
	"answer4": "Infinito",
	"right_answer": "{}"
},
{
	"question": "Num grupo de 80 pessoas, 60 bebem café e 40 bebem chá. Se todos bebem pelo menos um, quantos bebem ambos?",
	"answer1": "10",
	"answer2": "20",
	"answer3": "30",
	"answer4": "40",
	"right_answer": "20"
},
{
	"question": "Se |A ∪ B| = |A| + |B|, o que podemos afirmar sobre A e B?",
	"answer1": "São iguais",
	"answer2": "São vazios",
	"answer3": "Interseção é vazia",
	"answer4": "São infinitos",
	"right_answer": "Interseção é vazia"
},
{
	"question": "Qual é o cardinal do conjunto A = {x ∈ Z | 0 < x < 5}?",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "4"
},
{
	"question": "De 35 pessoas, 20 leram o livro A, 15 leram o livro B e 8 não leram nenhum. Quantas leram ambos?",
	"answer1": "5",
	"answer2": "8",
	"answer3": "10",
	"answer4": "12",
	"right_answer": "8"
},
{
	"question": "Qual é o cardinal do conjunto das vogais presentes na palavra 'psicologia'?",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "3"
},
{
	"question": "Em um grupo, 10 pessoas gostam apenas de gatos, 15 apenas de cães e 5 de ambos. Quantas pessoas há no grupo?",
	"answer1": "20",
	"answer2": "25",
	"answer3": "30",
	"answer4": "35",
	"right_answer": "30"
},
{
	"question": "Se A = {x | x é divisor positivo de 6} e B = {x | x é divisor positivo de 4}, quantos elementos tem A ∪ B?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "6",
	"answer4": "7",
	"right_answer": "5"
},
{
	"question": "Qual é o cardinal do conjunto das letras da palavra 'estudante'?",
	"answer1": "7",
	"answer2": "8",
	"answer3": "9",
	"answer4": "6",
	"right_answer": "7"
},
{
	"question": "Qual é o cardinal do conjunto das letras da palavra 'professor'?",
	"answer1": "6",
	"answer2": "7",
	"answer3": "8",
	"answer4": "9",
	"right_answer": "6"
},
{
	"question": "Qual é o cardinal do conjunto das letras da palavra 'escola'?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "6",
	"answer4": "7",
	"right_answer": "6"
},
{
	"question": "Qual é o cardinal do conjunto das letras da palavra 'algoritmo'?",
	"answer1": "7",
	"answer2": "8",
	"answer3": "9",
	"answer4": "10",
	"right_answer": "8"
},
{
	"question": "Qual é o cardinal do conjunto dos divisores positivos de 20?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "6",
	"answer4": "7",
	"right_answer": "6"
},
{
	"question": "Qual é o cardinal do conjunto dos divisores positivos de 18?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "6",
	"answer4": "7",
	"right_answer": "6"
},
{
	"question": "O conjunto dos múltiplos positivos de 6 menores que 30 tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "4"
},
{
	"question": "O conjunto dos múltiplos positivos de 7 menores que 40 tem cardinal:",
	"answer1": "4",
	"answer2": "5",
	"answer3": "6",
	"answer4": "7",
	"right_answer": "5"
},
{
	"question": "O conjunto dos números primos entre 10 e 20 é:",
	"answer1": "{11, 13, 17, 19}",
	"answer2": "{11, 15, 17, 19}",
	"answer3": "{11, 13, 17}",
	"answer4": "{13, 17, 19}",
	"right_answer": "{11, 13, 17, 19}"
},
{
	"question": "O conjunto dos números primos menores que 10 é:",
	"answer1": "{1, 2, 3, 5, 7}",
	"answer2": "{2, 3, 5, 7}",
	"answer3": "{3, 5, 7, 9}",
	"answer4": "{2, 4, 6, 8}",
	"right_answer": "{2, 3, 5, 7}"
},
{
	"question": "Qual é o conjunto dos números ímpares entre 10 e 20?",
	"answer1": "{11, 13, 15, 17, 19}",
	"answer2": "{11, 13, 17, 19}",
	"answer3": "{11, 15, 19}",
	"answer4": "{13, 15, 17}",
	"right_answer": "{11, 13, 15, 17, 19}"
},
{
	"question": "O conjunto dos números pares entre 11 e 19 tem cardinal:",
	"answer1": "3",
	"answer2": "4",
	"answer3": "5",
	"answer4": "6",
	"right_answer": "4"
},
{
	"question": "O conjunto dos quadrados perfeitos menores que 30 (incluindo 0) é:",
	"answer1": "{0, 1, 4, 9, 16, 25}",
	"answer2": "{1, 4, 9, 16, 25}",
	"answer3": "{0, 2, 4, 8, 16}",
	"answer4": "{1, 2, 3, 4, 5}",
	"right_answer": "{0, 1, 4, 9, 16, 25}"
},
{
	"question": "O conjunto dos cubos perfeitos menores que 30 (incluindo 0) tem cardinal:",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "4"
},
{
	"question": "Se um conjunto A possui 6 elementos, quantos subconjuntos ele tem?",
	"answer1": "32",
	"answer2": "64",
	"answer3": "128",
	"answer4": "36",
	"right_answer": "64"
},
{
	"question": "Se um conjunto B possui 7 elementos, quantos subconjuntos ele tem?",
	"answer1": "64",
	"answer2": "128",
	"answer3": "256",
	"answer4": "49",
	"right_answer": "128"
},
{
	"question": "Quantos subconjuntos possui o conjunto {a, b, c, d, e}?",
	"answer1": "16",
	"answer2": "25",
	"answer3": "32",
	"answer4": "64",
	"right_answer": "32"
},
{
	"question": "Qual é o cardinal do conjunto das partes do conjunto vazio?",
	"answer1": "0",
	"answer2": "1",
	"answer3": "2",
	"answer4": "Infinito",
	"right_answer": "1"
},
{
	"question": "Quantos subconjuntos possui o conjunto {x}?",
	"answer1": "0",
	"answer2": "1",
	"answer3": "2",
	"answer4": "3",
	"right_answer": "2"
},
{
	"question": "Se A={1, 2, 3} e B={2, 3, 4, 5}, qual é o conjunto A - B?",
	"answer1": "{1, 4, 5}",
	"answer2": "{4, 5}",
	"answer3": "{2, 3}",
	"answer4": "{1}",
	"right_answer": "{1}"
},
{
	"question": "Se A={a, b, c} e B={c, d, e}, qual é o conjunto B - A?",
	"answer1": "{a, b}",
	"answer2": "{d, e}",
	"answer3": "{a, b, d, e}",
	"answer4": "{c}",
	"right_answer": "{d, e}"
},
{
	"question": "Se |A|=10, |B|=12 e |A ∩ B|=3, qual é o valor de |A ∪ B|?",
	"answer1": "19",
	"answer2": "22",
	"answer3": "25",
	"answer4": "15",
	"right_answer": "19"
},
{
	"question": "Se |A ∪ B|=40, |A|=25 e |B|=20, qual é o valor de |A ∩ B|?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "20",
	"right_answer": "5"
},
{
	"question": "Se |A|=15, |B|=15 e |A ∩ B|=15, qual é o valor de |A ∪ B|?",
	"answer1": "15",
	"answer2": "30",
	"answer3": "0",
	"answer4": "45",
	"right_answer": "15"
},
{
	"question": "Se A ⊂ B, |A|=5 e |B|=8, qual é o valor de |A ∩ B|?",
	"answer1": "3",
	"answer2": "5",
	"answer3": "8",
	"answer4": "13",
	"right_answer": "5"
},
{
	"question": "Se A ⊂ B, |A|=5 e |B|=8, qual é o valor de |A ∪ B|?",
	"answer1": "3",
	"answer2": "5",
	"answer3": "8",
	"answer4": "13",
	"right_answer": "8"
},
{
	"question": "Se A e B são conjuntos disjuntos, |A|=7 e |B|=4, qual é o valor de |A ∩ B|?",
	"answer1": "0",
	"answer2": "3",
	"answer3": "4",
	"answer4": "11",
	"right_answer": "0"
},
{
	"question": "Se A e B são conjuntos disjuntos, |A|=7 e |B|=4, qual é o valor de |A ∪ B|?",
	"answer1": "3",
	"answer2": "7",
	"answer3": "11",
	"answer4": "28",
	"right_answer": "11"
},
{
	"question": "Se |A - B|=5, |B - A|=6 e |A ∩ B|=2, qual é o valor de |A ∪ B|?",
	"answer1": "11",
	"answer2": "13",
	"answer3": "15",
	"answer4": "9",
	"right_answer": "13"
},
{
	"question": "Em um grupo de 100 pessoas, 60 gostam de A, 50 de B e 20 de ambos. Quantas não gostam de nenhum?",
	"answer1": "10",
	"answer2": "20",
	"answer3": "30",
	"answer4": "40",
	"right_answer": "10"
},
{
	"question": "De 80 pessoas, 40 leem X, 30 leem Y e 15 não leem nenhum. Quantas leem ambos?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "20",
	"right_answer": "5"
},
{
	"question": "Num estacionamento com 50 carros, 30 têm ar condicionado, 20 têm direção hidráulica e 10 têm ambos. Quantos têm apenas ar condicionado?",
	"answer1": "10",
	"answer2": "20",
	"answer3": "30",
	"answer4": "40",
	"right_answer": "20"
},
{
	"question": "Numa sala de 60 alunos, 45 estudam Matemática e 30 estudam Física. Se todos estudam pelo menos um, quantos estudam ambos?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "20",
	"answer4": "25",
	"right_answer": "15"
},
{
	"question": "De 120 clientes, 80 compram pão, 60 compram leite e 20 não compram nenhum dos dois. Quantos compram ambos?",
	"answer1": "20",
	"answer2": "30",
	"answer3": "40",
	"answer4": "50",
	"right_answer": "40"
},
{
	"question": "Um grupo de 40 turistas: 20 falam inglês, 15 espanhol e 10 ambos. Quantos não falam nenhum desses idiomas?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "20",
	"answer4": "25",
	"right_answer": "15"
},
{
	"question": "Em um condomínio de 70 casas, 40 têm cachorro, 30 têm gato e 15 têm ambos. Quantas casas têm apenas gato?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "20",
	"answer4": "25",
	"right_answer": "15"
},
{
	"question": "Numa festa com 50 pessoas, 25 bebem refrigerante, 20 bebem suco e 10 bebem ambos. Quantas pessoas bebem apenas refrigerante?",
	"answer1": "10",
	"answer2": "15",
	"answer3": "20",
	"answer4": "25",
	"right_answer": "15"
},
{
	"question": "Numa classe de 30 alunos, 20 jogam xadrez, 15 jogam damas e 5 não jogam nenhum. Quantos jogam ambos?",
	"answer1": "5",
	"answer2": "10",
	"answer3": "15",
	"answer4": "20",
	"right_answer": "10"
},
{
	"question": "De 100 atletas, 60 fazem natação e 50 fazem corrida. Se 20 fazem apenas corrida, quantos fazem natação e corrida?",
	"answer1": "20",
	"answer2": "30",
	"answer3": "40",
	"answer4": "50",
	"right_answer": "30"
},
{
	"question": "Se |A|=10 e |A - B|=4, qual é o valor de |A ∩ B|?",
	"answer1": "4",
	"answer2": "6",
	"answer3": "10",
	"answer4": "14",
	"right_answer": "6"
},
{
	"question": "Qual é a união de {1, 2, 3} com o conjunto vazio?",
	"answer1": "{}",
	"answer2": "{0}",
	"answer3": "{1, 2, 3}",
	"answer4": "{1, 2, 3, 0}",
	"right_answer": "{1, 2, 3}"
},
{
	"question": "Qual é a interseção de {a, b, c} com o conjunto vazio?",
	"answer1": "{a, b, c}",
	"answer2": "{}",
	"answer3": "{0}",
	"answer4": "{a}",
	"right_answer": "{}"
},
{
	"question": "O conjunto A tem 4 elementos e B tem 5. Qual o número máximo possível de elementos de A ∪ B?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "9",
	"answer4": "20",
	"right_answer": "9"
},
{
	"question": "O conjunto A tem 4 elementos e B tem 5. Qual o número mínimo possível de elementos de A ∪ B?",
	"answer1": "4",
	"answer2": "5",
	"answer3": "9",
	"answer4": "0",
	"right_answer": "5"
},
{
	"question": "Se A = {x | x é um dígito do número 2024}, qual o cardinal de A?",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "3"
},
{
	"question": "Qual o cardinal do conjunto das vogais da palavra 'programador'?",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "5",
	"right_answer": "2"
},
{
	"question": "Se A = {1, 2} e B = {3, 4}, qual o cardinal de A ∪ B?",
	"answer1": "2",
	"answer2": "3",
	"answer3": "4",
	"answer4": "0",
	"right_answer": "4"
},
{
	"question": "Qual é o conjunto complementar de A em relação a B, sendo A = {1, 2} e B = {1, 2, 3, 4}?",
	"answer1": "{1, 2}",
	"answer2": "{3, 4}",
	"answer3": "{1, 2, 3, 4}",
	"answer4": "{}",
	"right_answer": "{3, 4}"
},
{
	"question": "Se 15 alunos gostam apenas de Matemática, 10 apenas de Física e 5 de ambos, quantos alunos há no total considerando esses dois grupos?",
	"answer1": "20",
	"answer2": "25",
	"answer3": "30",
	"answer4": "35",
	"right_answer": "30"
},
{
	"question": "Qual é a diferença simétrica entre A = {1, 2, 3} e B = {3, 4, 5} (elementos que estão em apenas um dos conjuntos)?",
	"answer1": "{3}",
	"answer2": "{1, 2, 4, 5}",
	"answer3": "{1, 2, 3, 4, 5}",
	"answer4": "{1, 2, 5}",
	"right_answer": "{1, 2, 4, 5}"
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
	calculate_answer_button_size()
	load_question()
	update_progress_bar()
	load_pokemons()
	
	var my_music = preload("res://audios/Pokemon Battle music.wav")
	MusicManager.play_music(my_music, 0.0)

func calculate_answer_button_size() -> void:
	var grid := button.get_parent() as GridContainer
	if grid == null:
		return
	
	var container := grid.get_parent() as Control
	if container == null:
		return
	
	var columns = max(1, grid.columns)
	var button_count := 0
	for child in grid.get_children():
		if child is Button:
			button_count += 1
	
	var rows = max(1, ceili(float(button_count) / columns))
	var h_separation = grid.get_theme_constant("h_separation")
	var v_separation = grid.get_theme_constant("v_separation")
	var available_width = container.size.x - (h_separation * (columns - 1))
	var available_height = container.size.y - (v_separation * (rows - 1))
	
	answer_button_size = Vector2(
		max(1.0, available_width / columns),
		max(1.0, available_height / rows)
	)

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
	var max_width = grid.size.x / grid.columns
	var max_height = grid.size.y / 2

	for i in range(4):
		buttons[i].text = answers[i]
	
	fit_button_text_to_container(button, max_width, max_height)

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
	if rng != 3 && !player_correct:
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
	on_player_answered(str($Menu/CenterContainer/GridContainer/Button.get_meta("answer_text")))


func _on_button_2_pressed() -> void:
	on_player_answered(str($Menu/CenterContainer/GridContainer/Button2.get_meta("answer_text")))


func _on_button_3_pressed() -> void:
	on_player_answered(str($Menu/CenterContainer/GridContainer/Button3.get_meta("answer_text")))


func _on_button_4_pressed() -> void:
	on_player_answered(str($Menu/CenterContainer/GridContainer/Button4.get_meta("answer_text")))
