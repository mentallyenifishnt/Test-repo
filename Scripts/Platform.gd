extends CharacterBody2D
class_name Platform

var speed: float = 0
@export var Size: float 

func _ready() -> void:
	$Sprite2D.scale.x = Size 
	$CollisionShape2D.scale.x = Size

func _physics_process(_delta: float) -> void:
	position.x -= speed
	pass

func _on_timer_timeout() -> void:
	queue_free()
