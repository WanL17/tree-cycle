extends Node

var base_position = Vector3(0, 0.92, -235);
var nb_of_deaths = 0

func player_reset(player: CharacterBody3D) -> void:
	player.position = global.base_position
	player.velocity = Vector3(0, 0, 0)
	player.rotation = Vector3(0, deg_to_rad(180), 0)
