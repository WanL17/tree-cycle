extends Control


@export var player: CharacterBody3D
@export var hud: Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud.hide()
	player.hide()

func _process(delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	hud.show()
	player.show()
	self.hide()

func _on_quit_pressed() -> void:
	get_tree().quit()
