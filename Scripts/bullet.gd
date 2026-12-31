extends Area2D

@export var LightOrb: PackedScene
@export var speed: CurrentSpeed
@export var direction = Vector2.LEFT
@export var damage = 1 

func _on_body_entered(body):
	if body is Player:
		if body.IsParrying:
			body.ParryHit()
			for i in randi_range(2, 5):
				var orb = LightOrb.instantiate()
				orb.global_position = global_position
				get_tree().current_scene.add_child.call_deferred(orb)
		else:
			body.TakeDamage(damage)
		
		queue_free()

	

func _physics_process(_delta):
	position += direction * speed.currentSpeed
	
func _ready():
	body_entered.connect(_on_body_entered)
