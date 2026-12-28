class_name CurrentSpeed
extends Resource

@export var currentSpeed: float

func UpdateSpeed(score):
	currentSpeed += score/5
	print(CurrentSpeed)
