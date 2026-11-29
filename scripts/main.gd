extends Node

var game_over: bool = false

func _on_play_pressed() -> void:
	$ProtoController.show()
	$MenuLayer.hide()
