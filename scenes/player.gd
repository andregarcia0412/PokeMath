extends CharacterBody2D

@export var speed := 400

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var battle_transition: Control = $Battle_Transition
var char_skin: int

func _ready() -> void:
	char_skin = Global.animation_number
	if not Global.is_customization_screen and not Global.is_inside_gym:
		position = Global.player_position
	
func _process(delta: float) -> void:
	if Global.is_inside_gym:
		scale = Vector2(2.75, 2.75)
		if not Global.dialogue_box_open:
			_movement(delta)
	elif not Global.is_customization_screen:
		scale = Vector2(2.75, 2.75)
		if not Global.dialogue_box_open:
			_movement(delta)
		Global.player_position = position
	move_and_slide()
	
func _movement(delta:float):
	if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
		var x_direction = Input.get_axis("left", "right")
		position.x += speed * x_direction * delta
		
		if x_direction < 0:
			animated_sprite_2d.play(str(char_skin)+"-side")
			animated_sprite_2d.flip_h = false
		else:
			animated_sprite_2d.play(str(char_skin)+"-side")
			animated_sprite_2d.flip_h = true
	else:
		var y_direction = Input.get_axis("up", "down")
		position.y += speed * y_direction * delta
		
		if y_direction > 0:
			animated_sprite_2d.play(str(char_skin)+"-front")
		elif y_direction < 0:
			animated_sprite_2d.play(str(char_skin)+"-back")
		else:
			if y_direction > 0:
				animated_sprite_2d.play(str(char_skin)+"-front_idle")
			else:
				animated_sprite_2d.play(str(char_skin)+"-front_idle")

func on_grass_triggered():
	battle_transition.visible = true
	battle_transition.play_start_transition(func(): get_tree().change_scene_to_file("res://scenes/battle_scene.tscn"))

func _on_area_2d_area_entered(area: Area2D) -> void:
	randomize()
	if area.get_parent() is Grass and randi_range(0,30) == 5:
		on_grass_triggered()
