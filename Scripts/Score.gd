extends Node
@onready var scoreCount = $"../../CanvasLayer/Label"
@export var speed: CurrentSpeed
var score: int
var level: int = 1
func Add_Score():
	score += 1
	scoreCount.text = "Score: " + str(score) 
	speed.UpdateSpeed(score)
