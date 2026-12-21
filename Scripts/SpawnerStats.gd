class_name SpawnerStats 
extends Resource

@export var CurrentSpeed: float

func UpdateSpeed(score):
	CurrentSpeed += score/5
	print(CurrentSpeed)
