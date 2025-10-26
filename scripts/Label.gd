extends Node

@onready var score_label = $ScoreLabel  # Adjust the path if nested deeper

func _process(_delta):
	score_label.text = "Score: " + str(global.score)
