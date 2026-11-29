extends Control

@export var main_menu: Control
@export var player: CharacterBody3D

func _on_play_again_pressed() -> void:
	main_menu.show()
	self.hide()
	player.position = global.base_position
	player.hide()

func _on_quit_pressed() -> void:
	get_tree().quit()
