extends Area2D
@onready var player = get_tree().get_first_node_in_group("Player")
@export var MaxStartingVelocity: float
@export var MinStartingVelocity: float
@export var Gravity: float 
@export var Deceleration: float
@export var Acceleration: float
@export var LifeTime: float
@export var MaxSpeed: float
var floatToPlayer: bool = false
var y_velocity: float
var last_x: float
var x_velocity: float

@export var HealingAmount: int

func _on_body_entered(body):
	if body.has_method("Heal") and floatToPlayer == true:
		body.Heal(HealingAmount)
		queue_free()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	last_x = position.x
	body_entered.connect(_on_body_entered)
	y_velocity = randf_range(-MaxStartingVelocity, -MinStartingVelocity)
	var starting_vel = randf_range(MaxStartingVelocity, MinStartingVelocity)
	if randf() < 0.5:
		starting_vel = -starting_vel
	x_velocity = starting_vel

func _process(delta: float) -> void:
	LifeTime -= delta
	if LifeTime < 0:
		floatToPlayer = true

func _physics_process(delta: float) -> void:
	if floatToPlayer == false:
		x_velocity = move_toward(x_velocity, 0, Deceleration * delta)
		y_velocity = move_toward(y_velocity, 0, Deceleration * delta)
	else:
		var target = global_position.direction_to(player.global_position) * MaxSpeed
		x_velocity = move_toward(x_velocity, target.x, Acceleration * delta)
		y_velocity = move_toward(y_velocity, target.y, Acceleration * delta)
	
	position.y += y_velocity
	position.x += x_velocity
	
	for body in get_overlapping_bodies():
		_on_body_entered(body)
