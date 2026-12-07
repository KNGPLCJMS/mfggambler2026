extends Camera2D

func _ready() -> void:
	enabled = true
	position = Vector2.ZERO

	position_smoothing_enabled = true
	position_smoothing_speed = 5.0
