extends Node2D
@export var MaxPosition: float 
@export var MinPosition: float
@export var Follow: Node2D
@export var MoveTime: float
var _moveTimer: float
@export var ObjectVelocity: float

#coloration so we know which one is which in the scene
@export_range(0, 1) var Red: float
@export_range(0, 1) var Green: float
@export_range(0, 1) var Blue: float 

@export var SpawnScene: PackedScene
@export var MinPlatformLength: float
@export var MaxPlatformLength: float

func _ready() -> void:
	$Sprite2D.modulate = Color(Red, Green, Blue)
	position.y = randf_range(MinPosition, - MaxPosition)
func _process(delta: float) -> void:
	if _moveTimer > 0:
		_moveTimer -= delta
	else:
		_movePosition()
	
	
func _movePosition():
	var FollowPosition = Follow.global_position.y
	var object = SpawnScene.instantiate()
	#sets the object spawn position to the spawners current position
	object.global_position = global_position
	#checking if the object being spawned is a platform
	if object is Platform:
		object.Size = randf_range(MinPlatformLength, MaxPlatformLength)
	#sets speed of object
	if "speed" in object:
		object.speed = ObjectVelocity
	#spawns object
	get_tree().current_scene.add_child.call_deferred(object)
	position.y = randf_range(FollowPosition + MinPosition, FollowPosition - MaxPosition)
	_moveTimer = MoveTime
