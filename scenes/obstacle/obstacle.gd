extends Node

@export var player: CharacterBody3D

func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_3d_body_entered(body: Node3D) -> void:
	if (body == player) :
		body.position =  global.base_position
		print("ahhhh almost almost")
		global.nb_of_deaths += 1
