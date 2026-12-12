extends Area2D

var speed: float = 0
@export var Bounce: float
var multiplier: float = 100

func _physics_process(delta: float) -> void:
	position.x -= speed

func _on_body_entered(body: Node2D) -> void:
	var bounceForce = Bounce * multiplier
	if body.name == "Player":
		body.velocity.y = -bounceForce
		queue_free()
	pass # Replace with function body.
