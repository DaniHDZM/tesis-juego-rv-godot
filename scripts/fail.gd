extends Area3D

@export var puntos_a_restar: int = 1
@onready var fail: AudioStreamPlayer3D = $OtherSound


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player_body"):
		fail.play()

		ScoreManager.score -= puntos_a_restar
		print("Puntaje actual:", ScoreManager.score)

		await get_tree().create_timer(0.3).timeout
		
		queue_free()
