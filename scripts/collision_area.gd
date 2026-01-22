extends Area3D

@onready var marker = $"../../Marker3D"
@onready var pickable_sound = $PickableSound
@onready var other_sound = $OtherSound


func _ready():
	if not is_connected("body_entered", Callable(self, "_on_body_entered")):
		connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node3D) -> void:
	if body.name == "cylinder":
		pickable_sound.play()
		body.global_transform.origin = marker.global_transform.origin
		ScoreManager.score += 1
	else:
		body.global_transform.origin = marker.global_transform.origin
		other_sound.play()
		ScoreManager.fails += 1
