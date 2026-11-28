extends Node

var game_over: bool = false

const host = "localhost"
const port = 9999

func _on_host_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(port, 2)
	multiplayer.multiplayer_peer = peer
	
	$MenuLayer.hide()

	var id = 1

	var host_node = Node3D.new()
	host_node.set_script(load("res://scripts/player_wheels_handle.gd"))
	host_node.name = str(id)
	
	$ProtoController.add_child(host_node)
	
	multiplayer.peer_connected.connect(set_other_client)

func set_other_client(id):
	var client_node = Node3D.new()
	client_node.set_script(load("res://scripts/player_handlebar_handle.gd"))
	client_node.name = str(id)
	
	$ProtoController.add_child(client_node)

func _on_join_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	
	peer.create_client(host, port)
	multiplayer.multiplayer_peer = peer
	
	$MenuLayer.hide()
	# TODO: find a way to "propagate" the current children of ProtoController
	# to the clients
