extends Node3D

func _ready() -> void:
	var meshInstance: MeshInstance3D = self.get_children()[0]
	var col := CollisionShape3D.new()
	col.shape = meshInstance.mesh.create_convex_shape()
	col.transform = meshInstance.transform
	var staticBody = meshInstance.get_children()[0]
	staticBody.add_child(col)

func _process(delta: float) -> void:
	pass
