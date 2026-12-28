extends Node2D

@export var Stats: CurrentSpeed
@export var Follow: Node2D
@export var MaxPosition: float 
@export var MinPosition: float
@export var MoveMaxTime: float
@export var MoveMinTime: float
@export var StartTime: float
var startTimer: float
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
	startTimer = StartTime
func _process(delta: float) -> void:
	if startTimer > 0:
		startTimer -= delta 
	if _moveTimer > 0:
		_moveTimer -= delta
	else:
		_movePosition()
		if startTimer <= 0: 
			_spawnObject()
	
	
func _movePosition():
	if Follow != null:
		var FollowPosition = Follow.global_position.y
		position.y = randf_range(FollowPosition + MinPosition, FollowPosition - MaxPosition)
		
	_moveTimer = randf_range(MoveMaxTime, MoveMinTime)
func _spawnObject():
	var object = SpawnScene.instantiate()
	#sets the object spawn position to the spawners current position
	object.global_position = global_position
	#checking if the object being spawned is a platform
	if object is Platform:
		object.Size = randf_range(MinPlatformLength, MaxPlatformLength)
	#spawns object
	get_tree().current_scene.add_child.call_deferred(object)
	pass
