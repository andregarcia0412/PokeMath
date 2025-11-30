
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

var pokemons = ["riolu", "ralts", "axew", "beelsprout", "vulpix", "sandile", "ponita", "pikachu", "exeggute", "eevee"]

var questions = [
	{
		"question":"Tenho 3 caixas com 24 brinquedos cada. Quantos brinquedos no total?",
		"answer1":"48",
		"answer2":"60",
		"answer3":"50",
		"answer4":"72",
		"right_answer":"72"
	},
	{
		"question":"Uma corrida tem 5 voltas de 400 metros. Qual é a distância total?",
		"answer1":"1500",
		"answer2":"1800",
		"answer3":"1600",
		"answer4":"2000",
		"right_answer":"2000"
	},
	{
		"question":"Um trem tem 10 vagões, e cada vagão tem 48 lugares. Quantos lugares há no total?",
		"answer1":"420",
		"answer2":"460",
		"answer3":"500",
		"answer4":"480",
		"right_answer":"480"
	},
	{
		"question":"Em uma sala há 8 fileiras com 6 carteiras em cada. Quantas carteiras há?",
		"answer1":"42",
		"answer2":"36",
		"answer3":"60",
		"answer4":"48",
		"right_answer":"48"
	},
	{
		"question":"Um aluno leu 45 páginas por dia durante 7 dias. Quantas páginas ele leu?",
		"answer1":"270",
		"answer2":"250",
		"answer3":"400",
		"answer4":"315",
		"right_answer":"315"
	},
	{
		"question":"Uma loja vende 25 camisetas por dia. Quantas em 4 dias?",
		"answer1":"50",
		"answer2":"75",
		"answer3":"120",
		"answer4":"100",
		"right_answer":"100"
	},
	{
		"question":"Se um litro de suco serve 4 copos, quantos copos servem 6 litros?",
		"answer1":"20",
		"answer2":"18",
		"answer3":"30",
		"answer4":"24",
		"right_answer":"24"
	},
	{
		"question":"Um pacote tem 250 gramas. Quantos gramas há em 5 pacotes?",
		"answer1":"1000",
		"answer2":"1100",
		"answer3":"1300",
		"answer4":"1250",
		"right_answer":"1250"
	},
	{
		"question":"Em uma fazenda há 12 vacas, e cada vaca tem 4 patas. Quantas patas no total?",
		"answer1":"36",
		"answer2":"50",
		"answer3":"60",
		"answer4":"48",
		"right_answer":"48"
	},
	{
		"question":"Uma caixa pesa 8 kg. Quantas caixas pesam 64 kg?",
		"answer1":"6",
		"answer2":"10",
		"answer3":"9",
		"answer4":"8",
		"right_answer":"8"
	},
	{
		"question":"Uma pizza custa R$ 32. Quanto custam 3 pizzas iguais?",
		"answer1":"90",
		"answer2":"94",
		"answer3":"80",
		"answer4":"96",
		"right_answer":"96"
	},
	{
		"question":"Um caderno custa R$ 14 e uma caneta R$ 5. Quanto custam juntos?",
		"answer1":"15",
		"answer2":"20",
		"answer3":"10",
		"answer4":"19",
		"right_answer":"19"
	},
	{
		"question":"Tenho R$ 200 e compro um jogo de R$ 135. Quanto sobra?",
		"answer1":"55",
		"answer2":"80",
		"answer3":"50",
		"answer4":"65",
		"right_answer":"65"
	},
	{
		"question":"Um número somado com 45 dá 120. Qual é esse número?",
		"answer1":"60",
		"answer2":"70",
		"answer3":"90",
		"answer4":"75",
		"right_answer":"75"
	},
	{
		"question":"A soma de três números é 90. Se dois deles são 25 e 30, qual é o terceiro?",
		"answer1":"25",
		"answer2":"40",
		"answer3":"50",
		"answer4":"35",
		"right_answer":"35"
	},
	{
		"question":"Ana tem 12 balas e dá metade para seu amigo. Com quantas ela fica?",
		"answer1":"8",
		"answer2":"4",
		"answer3":"3",
		"answer4":"6",
		"right_answer":"6"
	},
	{
		"question":"Um cachorro come 2 latas de ração por dia. Quantas latas ele come em uma semana?",
		"answer1":"10",
		"answer2":"12",
		"answer3":"20",
		"answer4":"14",
		"right_answer":"14"
	},
	{
		"question":"João tinha 50 reais. Comprou um lanche de 18 reais e um suco de 7 reais. Quanto sobrou?",
		"answer1":"30",
		"answer2":"20",
		"answer3":"27",
		"answer4":"25",
		"right_answer":"25"
	},
	{
		"question":"Um bolo foi dividido em 10 fatias. Se 4 foram comidas, qual fração restou?",
		"answer1":"4/10",
		"answer2":"6/8",
		"answer3":"3/10",
		"answer4":"6/10",
		"right_answer":"6/10"
	},
	{
		"question":"Uma caixa tem 24 garrafas. Se já foram usadas 9, quantas ainda restam?",
		"answer1":"16",
		"answer2":"12",
		"answer3":"10",
		"answer4":"15",
		"right_answer":"15"
	},
	{
		"question":"Um trem tem 8 vagões, e cada vagão leva 30 pessoas. Quantas pessoas cabem no trem inteiro?",
		"answer1":"200",
		"answer2":"220",
		"answer3":"300",
		"answer4":"240",
		"right_answer":"240"
	},
	{
		"question":"Um livro tem 120 páginas. Se Pedro lê 15 por dia, em quantos dias ele termina?",
		"answer1":"10",
		"answer2":"5",
		"answer3":"6",
		"answer4":"8",
		"right_answer":"8"
	},
	{
		"question":"Uma caixa tem 36 ovos. Se cada bandeja tem 12, quantas bandejas há?",
		"answer1":"2",
		"answer2":"4",
		"answer3":"1",
		"answer4":"3",
		"right_answer":"3"
	},
	{
		"question":"Um carro percorre 60 km por hora. Quantos km ele percorre em 4 horas?",
		"answer1":"200",
		"answer2":"220",
		"answer3":"180",
		"answer4":"240",
		"right_answer":"240"
	},
	{
		"question":"Maria comprou 3 brinquedos de R$ 25 cada. Quanto ela pagou no total?",
		"answer1":"70",
		"answer2":"65",
		"answer3":"60",
		"answer4":"75",
		"right_answer":"75"
	},
	{
		"question":"Um pacote com 9 balas é dividido igualmente entre 3 crianças. Quantas balas cada uma ganha?",
		"answer1":"2",
		"answer2":"4",
		"answer3":"1",
		"answer4":"3",
		"right_answer":"3"
	},
	{
		"question":"Um tanque cheio tem 60 litros de água. Foram usados 25 litros. Quantos ainda restam?",
		"answer1":"30",
		"answer2":"20",
		"answer3":"50",
		"answer4":"35",
		"right_answer":"35"
	},
	{
		"question":"Se 1 chocolate custa R$ 8, quanto custam 5 chocolates iguais?",
		"answer1":"30",
		"answer2":"45",
		"answer3":"50",
		"answer4":"40",
		"right_answer":"40"
	},
	{
		"question":"Uma árvore tem 15 maçãs. Se caem 6, quantas ficam?",
		"answer1":"8",
		"answer2":"12",
		"answer3":"5",
		"answer4":"9",
		"right_answer":"9"
	},
	{
		"question":"Uma mochila pesa 3 kg. Duas mochilas iguais pesam quanto?",
		"answer1":"5",
		"answer2":"9",
		"answer3":"8",
		"answer4":"6",
		"right_answer":"6"
	},
	{
		"question":"Um ônibus tem 40 lugares e 27 estão ocupados. Quantos ainda estão vazios?",
		"answer1":"10",
		"answer2":"20",
		"answer3":"5",
		"answer4":"13",
		"right_answer":"13"
	},
	{
		"question":"Se uma pizza custa R$ 36 e vai ser dividida entre 4 pessoas, quanto cada uma paga?",
		"answer1":"10",
		"answer2":"8",
		"answer3":"12",
		"answer4":"9",
		"right_answer":"9"
	},
	{
		"question":"Um pote tem 100 balas. Se ¼ foi comido, quantas sobraram?",
		"answer1":"50",
		"answer2":"60",
		"answer3":"25",
		"answer4":"75",
		"right_answer":"75"
	},
	{
		"question":"Um número somado a 37 resulta em 100. Qual é o número?",
		"answer1":"50",
		"answer2":"70",
		"answer3":"80",
		"answer4":"63",
		"right_answer":"63"
	},
	{
		"question":"Complete a sequência: 2, 4, 6, 8, _",
		"answer1":"12",
		"answer2":"6",
		"answer3":"11",
		"answer4":"10",
		"right_answer":"10"
	},
	{
		"question":"Complete: 5, 10, 15, 20, _",
		"answer1":"25",
		"answer2":"22",
		"answer3":"28",
		"answer4":"30",
		"right_answer":"25"
	},
	{
		"question":"Complete: 1, 2, 4, 8, 16, _",
		"answer1":"20",
		"answer2":"30",
		"answer3":"10",
		"answer4":"32",
		"right_answer":"32"
	},
	{
		"question":"Complete: 100, 90, 80, 70, _",
		"answer1":"60",
		"answer2":"55",
		"answer3":"75",
		"answer4":"65",
		"right_answer":"60"
	},
	{
		"question":"Complete: 7, 14, 21, 28, _",
		"answer1":"32",
		"answer2":"36",
		"answer3":"30",
		"answer4":"35",
		"right_answer":"35"
	},
	{
		"question":"Qual número vem depois de 3, 6, 12, 24, _?",
		"answer1":"36",
		"answer2":"30",
		"answer3":"50",
		"answer4":"48",
		"right_answer":"48"
	},
	{
		"question":"Em uma sequência: 9, 7, 5, 3, _ — qual é o próximo número?",
		"answer1":"1",
		"answer2":"4",
		"answer3":"0",
		"answer4":"2",
		"right_answer":"1"
	},
	{
		"question":"Se 2 → 4, 3 → 6, 4 → 8, então 5 → _",
		"answer1":"12",
		"answer2":"9",
		"answer3":"15",
		"answer4":"10",
		"right_answer":"10"
	},
	{
		"question":"Se o dobro de um número é 18, qual é o número?",
		"answer1":"10",
		"answer2":"8",
		"answer3":"12",
		"answer4":"9",
		"right_answer":"9"
	},
	{
		"question":"Um número mais 5 é igual ao dobro de 7. Qual é o número?",
		"answer1":"9",
		"answer2":"10",
		"answer3":"12",
		"answer4":"14",
		"right_answer":"9"
	},
	{
		"question":"Se 1 gato tem 4 patas, quantas patas têm 7 gatos?",
		"answer1":"20",
		"answer2":"30",
		"answer3":"32",
		"answer4":"28",
		"right_answer":"28"
	},
	{
		"question":"O dobro de um número é 24. Qual é o número?",
		"answer1":"10",
		"answer2":"14",
		"answer3":"20",
		"answer4":"12",
		"right_answer":"12"
	},
	{
		"question":"O triplo de um número é 27. Qual é o número?",
		"answer1":"12",
		"answer2":"10",
		"answer3":"8",
		"answer4":"9",
		"right_answer":"9"
	},
	{
		"question":"Qual é o próximo número: 10, 20, 30, 40, _?",
		"answer1":"45",
		"answer2":"60",
		"answer3":"55",
		"answer4":"50",
		"right_answer":"50"
	},
	{
		"question":"Qual é o próximo número: 81, 64, 49, 36, _?",
		"answer1":"30",
		"answer2":"20",
		"answer3":"28",
		"answer4":"25",
		"right_answer":"25"
	},
	{
		"question":"Um número é maior que 25 e menor que 30. É múltiplo de 3. Qual é o número?",
		"answer1":"27",
		"answer2":"29",
		"answer3":"26",
		"answer4":"28",
		"right_answer":"27"
	},
	{
		"question":"Se 5 + 5 = 10, 6 + 6 = 12, 7 + 7 = _",
		"answer1":"14",
		"answer2":"16",
		"answer3":"10",
		"answer4":"18",
		"right_answer":"14"
	},
	{
		"question":"Se a sequência é 2, 5, 8, 11, 14... Qual o próximo número?",
		"answer1":"17",
		"answer2":"15",
		"answer3":"18",
		"answer4":"19",
		"right_answer":"17"
	},
	{
		"question":"Em uma sequência: 3, 9, 27, _ — qual vem a seguir?",
		"answer1":"60",
		"answer2":"90",
		"answer3":"100",
		"answer4":"81",
		"right_answer":"81"
	},
	{
		"question":"Se ¼ de um número é 5, qual é o número?",
		"answer1":"15",
		"answer2":"10",
		"answer3":"30",
		"answer4":"20",
		"right_answer":"20"
	},
	{
		"question": "Quanto é 50 + 40?",
		"answer1": "80",
		"answer2": "90",
		"answer3": "100",
		"answer4": "70",
		"right_answer": "90"
	},
	{
		"question": "Quanto é 100 - 30?",
		"answer1": "70",
		"answer2": "60",
		"answer3": "80",
		"answer4": "50",
		"right_answer": "70"
	},
	{
		"question": "Quanto é 5 x 5?",
		"answer1": "20",
		"answer2": "30",
		"answer3": "25",
		"answer4": "35",
		"right_answer": "25"
	},
	{
		"question": "Quanto é 18 dividido por 2?",
		"answer1": "8",
		"answer2": "10",
		"answer3": "7",
		"answer4": "9",
		"right_answer": "9"
	},
	{
		"question": "Qual é o dobro de 10?",
		"answer1": "20",
		"answer2": "15",
		"answer3": "30",
		"answer4": "12",
		"right_answer": "20"
	},
	{
		"question": "Qual é a metade de 20?",
		"answer1": "5",
		"answer2": "10",
		"answer3": "15",
		"answer4": "8",
		"right_answer": "10"
	},
	{
		"question": "Qual número vem depois de 999?",
		"answer1": "100",
		"answer2": "998",
		"answer3": "1001",
		"answer4": "1000",
		"right_answer": "1000"
	},
	{
		"question": "Quanto é 200 + 300?",
		"answer1": "500",
		"answer2": "400",
		"answer3": "600",
		"answer4": "450",
		"right_answer": "500"
	},
	{
		"question": "Quanto é 500 - 100?",
		"answer1": "300",
		"answer2": "350",
		"answer3": "450",
		"answer4": "400",
		"right_answer": "400"
	},
	{
		"question": "Quanto é 7 x 3?",
		"answer1": "20",
		"answer2": "21",
		"answer3": "18",
		"answer4": "24",
		"right_answer": "21"
	},
	{
		"question": "Quantos minutos tem 1 hora?",
		"answer1": "30",
		"answer2": "50",
		"answer3": "60",
		"answer4": "100",
		"right_answer": "60"
	},
	{
		"question": "Quantos cm tem 1 metro?",
		"answer1": "10",
		"answer2": "100",
		"answer3": "50",
		"answer4": "1000",
		"right_answer": "100"
	},
	{
		"question": "Quanto é 15 + 15?",
		"answer1": "30",
		"answer2": "25",
		"answer3": "35",
		"answer4": "20",
		"right_answer": "30"
	},
	{
		"question": "Quanto é 45 - 5?",
		"answer1": "35",
		"answer2": "50",
		"answer3": "40",
		"answer4": "30",
		"right_answer": "40"
	},
	{
		"question": "Quanto é 10 x 8?",
		"answer1": "70",
		"answer2": "18",
		"answer3": "90",
		"answer4": "80",
		"right_answer": "80"
	},
	{
		"question": "Qual é o triplo de 5?",
		"answer1": "10",
		"answer2": "15",
		"answer3": "20",
		"answer4": "8",
		"right_answer": "15"
	},
	{
		"question": "Qual número é 'Mil e vinte'?",
		"answer1": "1002",
		"answer2": "1200",
		"answer3": "1020",
		"answer4": "10020",
		"right_answer": "1020"
	},
	{
		"question": "Quanto vale o '3' no número 135?",
		"answer1": "3",
		"answer2": "300",
		"answer3": "30",
		"answer4": "35",
		"right_answer": "30"
	},
	{
		"question": "Complete: 10, 15, 20, _",
		"answer1": "22",
		"answer2": "30",
		"answer3": "25",
		"answer4": "35",
		"right_answer": "25"
	},
	{
		"question": "Quanto é 9 + 8?",
		"answer1": "16",
		"answer2": "17",
		"answer3": "18",
		"answer4": "15",
		"right_answer": "17"
	},
	{
		"question": "Quanto é 25 - 6?",
		"answer1": "19",
		"answer2": "20",
		"answer3": "18",
		"answer4": "21",
		"right_answer": "19"
	},
	{
		"question": "Quanto é 6 x 4?",
		"answer1": "20",
		"answer2": "18",
		"answer3": "24",
		"answer4": "22",
		"right_answer": "24"
	},
	{
		"question": "Quanto é 30 dividido por 3?",
		"answer1": "5",
		"answer2": "10",
		"answer3": "15",
		"answer4": "8",
		"right_answer": "10"
	},
	{
		"question": "Quantos dias tem uma semana?",
		"answer1": "5",
		"answer2": "6",
		"answer3": "7",
		"answer4": "8",
		"right_answer": "7"
	},
	{
		"question": "Quanto é 1.000 + 500?",
		"answer1": "1005",
		"answer2": "1500",
		"answer3": "1050",
		"answer4": "2000",
		"right_answer": "1500"
	},
	{
		"question": "Quanto é 70 - 15?",
		"answer1": "65",
		"answer2": "55",
		"answer3": "60",
		"answer4": "50",
		"right_answer": "55"
	},
	{
		"question": "Quanto é 9 x 2?",
		"answer1": "16",
		"answer2": "18",
		"answer3": "20",
		"answer4": "14",
		"right_answer": "18"
	},
	{
		"question": "Qual é a metade de 16?",
		"answer1": "8",
		"answer2": "7",
		"answer3": "9",
		"answer4": "6",
		"right_answer": "8"
	},
	{
		"question": "Quanto é 8 + 7?",
		"answer1": "15",
		"answer2": "16",
		"answer3": "14",
		"answer4": "13",
		"right_answer": "15"
	},
	{
		"question": "Complete: 50, 40, 30, _",
		"answer1": "20",
		"answer2": "10",
		"answer3": "25",
		"answer4": "0",
		"right_answer": "20"
	},
	{
		"question": "Quanto vale 3 notas de 10?",
		"answer1": "13",
		"answer2": "3",
		"answer3": "30",
		"answer4": "300",
		"right_answer": "30"
	},
	{
		"question": "Quanto é 25 + 25?",
		"answer1": "40",
		"answer2": "45",
		"answer3": "60",
		"answer4": "50",
		"right_answer": "50"
	},
	{
		"question": "Quanto é 88 - 8?",
		"answer1": "80",
		"answer2": "88",
		"answer3": "70",
		"answer4": "78",
		"right_answer": "80"
	},
	{
		"question": "Quanto é 7 x 7?",
		"answer1": "42",
		"answer2": "49",
		"answer3": "56",
		"answer4": "47",
		"right_answer": "49"
	},
	{
		"question": "Quanto é 15 dividido por 3?",
		"answer1": "5",
		"answer2": "6",
		"answer3": "4",
		"answer4": "7",
		"right_answer": "5"
	},
	{
		"question": "Qual é o dobro de 7?",
		"answer1": "12",
		"answer2": "14",
		"answer3": "16",
		"answer4": "10",
		"right_answer": "14"
	},
	{
		"question": "Quantos gramas (g) tem 1 quilo (kg)?",
		"answer1": "10",
		"answer2": "100",
		"answer3": "1000",
		"answer4": "500",
		"right_answer": "1000"
	},
	{
		"question": "Quanto é 9 + 9?",
		"answer1": "18",
		"answer2": "16",
		"answer3": "20",
		"answer4": "19",
		"right_answer": "18"
	},
	{
		"question": "Quanto é 32 - 10?",
		"answer1": "20",
		"answer2": "22",
		"answer3": "12",
		"answer4": "25",
		"right_answer": "22"
	},
	{
		"question": "Quanto é 8 x 4?",
		"answer1": "30",
		"answer2": "34",
		"answer3": "32",
		"answer4": "28",
		"right_answer": "32"
	},
	{
		"question": "Qual é a metade de 100?",
		"answer1": "25",
		"answer2": "50",
		"answer3": "75",
		"answer4": "10",
		"right_answer": "50"
	},
	{
		"question": "Qual número é 'Dois mil e três'?",
		"answer1": "2003",
		"answer2": "2030",
		"answer3": "2300",
		"answer4": "20003",
		"right_answer": "2003"
	},
	{
		"question": "Quanto vale o '5' no número 521?",
		"answer1": "5",
		"answer2": "50",
		"answer3": "500",
		"answer4": "5000",
		"right_answer": "500"
	},
	{
		"question": "Quanto é 130 + 20?",
		"answer1": "140",
		"answer2": "150",
		"answer3": "160",
		"answer4": "145",
		"right_answer": "150"
	},
	{
		"question": "Quanto é 90 - 20?",
		"answer1": "70",
		"answer2": "60",
		"answer3": "80",
		"answer4": "75",
		"right_answer": "70"
	},
	{
		"question": "Quanto é 6 x 3?",
		"answer1": "15",
		"answer2": "16",
		"answer3": "18",
		"answer4": "21",
		"right_answer": "18"
	},
	{
		"question": "Quanto é 25 dividido por 5?",
		"answer1": "4",
		"answer2": "5",
		"answer3": "6",
		"answer4": "10",
		"right_answer": "5"
	},
	{
		"question": "Quanto é 40 + 30?",
		"answer1": "60",
		"answer2": "80",
		"answer3": "70",
		"answer4": "75",
		"right_answer": "70"
	},
	{
		"question": "Quantos metros tem 200 cm?",
		"answer1": "2",
		"answer2": "20",
		"answer3": "1",
		"answer4": "200",
		"right_answer": "2"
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
	question_index = randi_range(0,102)
	
	label.text = questions[question_index]["question"]
	button.text = questions[question_index]["answer" + str(answers_index[0])]
	button_2.text = questions[question_index]["answer" + str(answers_index[1])]
	button_3.text = questions[question_index]["answer" + str(answers_index[2])]
	button_4.text = questions[question_index]["answer" + str(answers_index[3])]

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
