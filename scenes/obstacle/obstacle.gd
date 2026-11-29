extends Node3D

@export var player: CharacterBody3D
@export var new_mesh: ArrayMesh
@export var node: Node3D

func _ready() -> void:
	var meshInstance: MeshInstance3D
	for area: Node in node.get_children():
		if area is Area3D:
			for child: Node in area.get_children():
				if child is MeshInstance3D:
					child.mesh = new_mesh
					var col := CollisionShape3D.new()
					col.shape = new_mesh.create_convex_shape()
					col.transform = child.transform
					area.add_child(col)

func _process(delta: float) -> void:
	pass

func _on_area_3d_body_entered(body: Node3D) -> void:
	if (body == player) :
		body.position =  global.base_position
		print("ahhhh almost almost")
		global.nb_of_deaths += 1
