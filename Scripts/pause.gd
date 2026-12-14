extends Node
@export var Canvas: Node

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
		get_tree().paused = !get_tree().paused 
	if get_tree().paused == true:
		Canvas.visible = true
	else:
		Canvas.visible = false
func _on_button_pressed() -> void:
	get_tree().paused = !get_tree().paused 
