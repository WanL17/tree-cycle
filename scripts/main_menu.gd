extends Control

@export var player: CharacterBody3D

func _ready() -> void:
	player.hide()
	global.nb_of_deaths = 0

func _on_play_pressed() -> void:
	global.player_reset(player)
	player.show()
	$"../HUD".show()
	self.hide()

func _on_quit_pressed() -> void:
	get_tree().quit()
