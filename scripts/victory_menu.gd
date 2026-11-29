extends Control

@export var menu_control: Control

func _on_play_again_pressed() -> void:
	menu_control.show()
	self.hide()
