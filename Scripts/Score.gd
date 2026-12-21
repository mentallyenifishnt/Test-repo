extends Node
@onready var scoreCount = $"../../CanvasLayer/Label"
@export var speed: SpawnerStats
var score: int
func Add_Score():
	score += 1
	scoreCount.text = "Score: " + str(score) 
	speed.UpdateSpeed(score)
