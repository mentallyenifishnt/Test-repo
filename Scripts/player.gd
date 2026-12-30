extends CharacterBody2D

class_name Player
@export var Stats: PlayerStats
@export var JumpForceMultiplier: float
@export var StaminaDrainRate: float
var currentStamina: float
var currentAirJumps: int
var IsGliding: bool
var IsCrouching: bool
@export var PlayerSpot: Node2D
var currentHealth: int 
func _ready():
	currentHealth = Stats.MaxHealth
	currentStamina = Stats.MaxGlideStamina
	
@onready var health_bar = $"../CanvasLayer2/HealthBar"
@onready var sprites = $AnimatedSprite2D
@onready var regular_hitbox = $CollisionShape2D
@onready var crouch_hitbox = $CrouchHitbox


func TakeDamage(Damage):
	currentHealth -= Damage
	health_bar.value = currentHealth
	if currentHealth == 0:
		die()

func Heal(Health):
	if currentHealth < Stats.MaxHealth:
		currentHealth += Health
	print(currentHealth)

func die():
	get_tree().reload_current_scene()

func _process(delta: float) -> void:
	if Input.is_action_pressed("Glide") and velocity.y > 0:
		IsGliding = true
		currentStamina -= StaminaDrainRate * delta 
	if not Input.is_action_pressed("Glide") or currentStamina <= 0:
		IsGliding = false
	if is_on_floor() and Input.is_action_pressed("Down"):
		IsCrouching = true
	else:
		IsCrouching = false

func _physics_process(delta: float) -> void:
	move_and_slide()
	global_position.x = PlayerSpot.global_position.x
	if not is_on_floor():
		if IsGliding:
			if velocity.y > Stats.GlideMaxVelocity:
				velocity.y = Stats.GlideMaxVelocity
			else:
				velocity += get_gravity() * Stats.GravityScale * delta
		else:
			velocity += get_gravity() * Stats.GravityScale * delta
	else:
		currentStamina = Stats.MaxGlideStamina
		currentAirJumps = 0
	if IsCrouching:
		crouch_hitbox.disabled = false
		regular_hitbox.disabled = true
		sprites.play("crouching")
	else:
		crouch_hitbox.disabled = true
		regular_hitbox.disabled = false
		sprites.play("Idle")
	
	
	if Input.is_action_just_pressed("Jump") and (is_on_floor() or currentAirJumps < Stats.MaxAirJumps):
		if Input.is_action_pressed("Down"):
			set_collision_mask_value(1, false)
			velocity.y = Stats.DownwardsVelocity * JumpForceMultiplier
			await get_tree().create_timer(0.2).timeout
			set_collision_mask_value(1, true)
		else:
			Jump()
	if velocity.y < 0 and Input.is_action_pressed("Jump") == false:
		velocity.y /= Stats.JumpCutForce
func Jump() -> void:
	var trueJumpForce = Stats.JumpForce * JumpForceMultiplier
	velocity.y = -trueJumpForce
	if not is_on_floor():
		currentAirJumps += 1
