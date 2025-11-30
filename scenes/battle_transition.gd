extends Control

@onready var black = $ColorRect
@onready var white = $WhiteFlash

func play_start_transition(on_finish: Callable = func(): pass):
	var tween = create_tween()

	var original_pos = position
	for i in range(8):
		tween.tween_callback(func():
			position = original_pos + Vector2(randi_range(-7, 7), randi_range(-7, 7))
		).set_delay(0.025)
	tween.tween_callback(func(): position = original_pos)

	tween.tween_property(white, "modulate:a", 1.0, 0.1)
	tween.tween_property(white, "modulate:a", 0.0, 0.15)

	tween.tween_property(black, "modulate:a", 1.0, 0.5)

	tween.finished.connect(on_finish)


func play_end_transition(on_finish: Callable = func(): pass):
	var tween = create_tween()
	var original_pos = position

	tween.tween_property(black, "modulate:a", 1.0, 0.5)

	tween.tween_callback(on_finish)

	tween.tween_property(white, "modulate:a", 1.0, 0.15)
	tween.tween_property(white, "modulate:a", 0.0, 0.1)

	for i in range(8):
		tween.tween_callback(func():
			position = original_pos + Vector2(randi_range(-7, 7), randi_range(-7, 7))
		).set_delay(0.025)

	tween.tween_callback(func(): position = original_pos)
	tween.tween_property(black, "modulate:a", 0.0, 0.5)
