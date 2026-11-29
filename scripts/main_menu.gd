extends Control

@export var player: CharacterBody3D

func _ready() -> void:
	player.hide()

func _on_play_pressed() -> void:
	global.player_reset(player)
	player.show()
	self.hide()

func _on_quit_pressed() -> void:
	get_tree().quit()
