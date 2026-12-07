extends Node2D
var inar = false
@onready var popup = $"."
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if inar:
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	inar = true # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	inar = false
	 # Replace with function body.
