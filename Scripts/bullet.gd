extends Area2D

var speed: float = 0
@export var direction = Vector2.LEFT
@export var damage = 1 

func _on_body_entered(body):
	if body.has_method("TakeDamage"):
		body.TakeDamage(damage)
	if body.name == "Player":
		queue_free()

	

func _physics_process(_delta):
	position += direction * speed
	
func _ready():
	body_entered.connect(_on_body_entered)
