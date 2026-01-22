extends Control

@onready var score_label = $Label
@onready var fails_label = $Label2

func _process(delta):
	score_label.text = "Aciertos: " + str(ScoreManager.score)
	fails_label.text = "Errores: " + str(ScoreManager.fails)
