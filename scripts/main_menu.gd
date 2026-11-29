extends Control

@export var play_button: Button
@export var quit_button: Button
@export var hud: Control
@export var player: CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud.hide()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	player.show()
	self.hide()
	hud.show()

func _on_quit_pressed() -> void:
	get_tree().quit()
