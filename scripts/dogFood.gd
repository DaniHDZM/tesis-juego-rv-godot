extends Area3D

@export var puntos: int = 1
@onready var game_timer: Timer = $"../../Timer" # Asegúrate de que el Timer esté en el nodo padre

func _ready():
	if not is_connected("body_entered", Callable(self, "_on_body_entered")):
		connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node3D) -> void:
	# Verificamos si el objeto es XRToolsPickable
	if body.name == "ComidaPerro":
		# Sumar puntos
		ScoreManager.score += puntos
		print("Puntaje actual:", ScoreManager.score)

		# Detener el timer (si existe)
		if game_timer and game_timer.is_stopped() == false:
			game_timer.stop()
			print("Timer detenido.")

		# Cambiar a la escena del menú
		get_tree().change_scene_to_file("res://game/main.tscn")
