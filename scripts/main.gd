extends Node

func _on_play_pressed() -> void:
	$ProtoController.show()
	$MenuLayer.hide()
