extends Node2D
@onready var label: Label = $Sprite2D/Label

func open_dialogue_box(text: String):
	Global.dialogue_box_open = true
	visible = true
	label.text = text
	position = Global.player_position + Vector2(0, 200)

func close():
	Global.dialogue_box_open = false
	visible = false
	label.text = ""
	position = Vector2(0,0)
