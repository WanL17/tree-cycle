extends Node3D

func _ready() -> void:
	print("Handlebar handler: ", name)
	set_multiplayer_authority(name.to_int(), false)

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority():
		return
	
	if Input.is_physical_key_pressed(KEY_A):
		print("Space is pressed (handlebar)")
		$"..".velocity.y = +5
	
	$"..".move_and_slide()

func _process(delta: float) -> void:
	if Input.is_physical_key_pressed(KEY_A):
		print("Handlebar process", get_multiplayer_authority())
