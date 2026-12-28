extends Area2D

@export var Bounce: float
var multiplier = 100
@export var LightOrb: PackedScene
@export var HealthOrb: PackedScene
@export var speed: CurrentSpeed

func _physics_process(_delta: float) -> void:
	position.x -= speed.currentSpeed

func _on_body_entered(body: Node2D) -> void:
	var bounceForce = Bounce * multiplier
	if body.name == "Player":
		body.velocity.y = -bounceForce
		var healing = HealthOrb.instantiate()
		healing.global_position = global_position
		get_tree().current_scene.add_child.call_deferred(healing)
		for i in randi_range(2, 5):
			var orb = LightOrb.instantiate()
			orb.global_position = global_position
			get_tree().current_scene.add_child.call_deferred(orb)
		queue_free()
	pass # Replace with function body.
