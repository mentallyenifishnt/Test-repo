extends Node
@onready var scoreCount = $"../../score/overall Score"
@onready var levelCount = $"../../score/Current Level"
@onready var nextLevelCount = $"../../score/Req score for Next Level"
@export var speed: CurrentSpeed
var score: int
var currentlevel: int = 1
var nextLevel: int = 10
@export var nextLevelCap: int 
@export var growthRate: float
var levelProgress: int = 0
func _ready() -> void:
	nextLevelCount.text = "Next Level: " + str(levelProgress) + " / " + str(nextLevel)
	


func Add_Score():
	score += 1
	levelProgress += 1
	scoreCount.text = "Score: " + str(score) 
	nextLevelCount.text = "Next Level: " + str(levelProgress) + " / " + str(nextLevel)
	if (levelProgress >= nextLevel) or (levelProgress == nextLevel):
		levelProgress = 0
		GoTo_Next_Level()

func GoTo_Next_Level():
	currentlevel += 1
	nextLevel = nextLevelCap * (1 - exp(-growthRate * score))
	levelCount.text = "LVL: " + str(currentlevel)
	nextLevelCount.text = "Next Level: " + str(levelProgress) + " / " + str(nextLevel)
	speed.UpdateSpeed(currentlevel)
	pass
