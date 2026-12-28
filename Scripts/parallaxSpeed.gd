extends Node2D

@export var Speed: CurrentSpeed

func _process(_delta: float) -> void:
	for layer in get_children():
		layer.autoscroll.x = Speed.currentSpeed * -layer.scroll_scale.x
		pass
