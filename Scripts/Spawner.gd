extends Node2D

@export var Stats: SpawnerStats
@export var Follow: Node2D
@export var MaxPosition: float 
@export var MinPosition: float
@export var MoveTime: float
@export var MinPlatformLength: float
@export var MaxPlatformLength: float
var _moveTimer: float

#coloration so we know which one is which in the scene
@export_range(0, 1) var Red: float
@export_range(0, 1) var Green: float
@export_range(0, 1) var Blue: float 

@export var SpawnScene: PackedScene


func _ready() -> void:
	$Sprite2D.modulate = Color(Red, Green, Blue)
	position.y = randf_range(MinPosition, - MaxPosition)
func _process(delta: float) -> void:
	if _moveTimer > 0:
		_moveTimer -= delta
	else:
		_movePosition()
		_spawnObject()
	
	
func _movePosition():
	if Follow != null:
		var FollowPosition = Follow.global_position.y
		position.y = randf_range(FollowPosition + MinPosition, FollowPosition - MaxPosition)
		
	_moveTimer = MoveTime
func _spawnObject():
	var object = SpawnScene.instantiate()
	#sets the object spawn position to the spawners current position
	object.global_position = global_position
	#checking if the object being spawned is a platform
	if object is Platform:
		object.Size = randf_range(MinPlatformLength, MaxPlatformLength)
	#sets speed of object
	if "speed" in object:
		object.speed = Stats.CurrentSpeed
	#spawns object
	get_tree().current_scene.add_child.call_deferred(object)
	pass
