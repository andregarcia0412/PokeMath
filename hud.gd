extends CanvasLayer

@onready var level = $level

func _process(delta: float) -> void:
	level.text = str(Global.level)
