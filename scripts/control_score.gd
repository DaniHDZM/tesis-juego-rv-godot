extends Control

@onready var score_label = $ScoreLabel
@onready var fails_label = $FailsLabel

func _process(delta):
	score_label.text = "Aciertos: " + str(ScoreManager.score)
	fails_label.text = "Errores: " + str(ScoreManager.fails)
