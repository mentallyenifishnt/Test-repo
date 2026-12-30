class_name CurrentSpeed
extends Resource

@export var currentSpeed: float


func UpdateSpeed(level):
	currentSpeed += level * 0.7
	print(currentSpeed)
