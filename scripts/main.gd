extends Node3D

var peer = ENetMultiplayerPeer.new()
const HOST = "localhost"
const PORT = 9999

@export var main_scene: PackedScene

func _on_join_pressed() -> void:
	peer.create_client(HOST, PORT)
	multiplayer.multiplayer_peer = peer

	print("Join pressed")

	$MenuLayer.hide()

func _on_host_pressed() -> void:
	peer.create_server(PORT, 1)
	multiplayer.multiplayer_peer = peer

	print("Host pressed")

	$MenuLayer.hide()

	multiplayer.peer_connected.connect(_add_player)
	_add_player()

func _add_player(id = 1):
	var main = main_scene.instantiate()
	main.name = str(id)
	call_deferred("add_child", main)
