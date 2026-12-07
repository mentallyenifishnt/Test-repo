extends Node
@onready var scoreCount = $"../../CanvasLayer/Label"
var score: int
func Add_Score():
	score += 1
	scoreCount.text = "Score: " + str(score) 
