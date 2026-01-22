extends Area3D

@export var puntos: int = 1
@onready var pickable_sound: AudioStreamPlayer3D = $PickableSound


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player_body"):
		pickable_sound.play()

		ScoreManager.score += puntos
		print("Puntaje actual:", ScoreManager.score)

		await get_tree().create_timer(0.3).timeout
		
		queue_free()
