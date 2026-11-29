extends CharacterBody3D

const SPEED = 20.0
const JUMP_VELOCITY = 4.5

@export var victory_control: Control
@export var main_menu: Control
@export var hud: Control
@export var victory_sound: AudioStreamPlayer
@export var fall_sound: AudioStreamPlayer
@export var drown_sound: AudioStreamPlayer
@export var hit_sound: AudioStreamPlayer

var victory_sound_played: bool = false

func _physics_process(delta: float) -> void:
	## Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var throttle_dir := Input.get_axis("down", "up")
	var rotate_dir := Input.get_axis("right", "left")
	
	if throttle_dir != 0:
		if throttle_dir > 0:
			rotate_y(rotate_dir * delta * abs(throttle_dir))
		else:
			rotate_y(rotate_dir * delta * abs(throttle_dir) * (-1))
		var current_y = velocity.y 
		velocity = -transform.basis.z * SPEED * throttle_dir
		velocity.y = current_y
	else:
		velocity = Vector3(0, velocity.y, 0)
	
	move_and_slide()
	for index in get_slide_collision_count():
		var collision := get_slide_collision(index)
		var body := collision.get_collider()
		
		#if body.name != "Road Hitbox":
			#print("Collided with: ", body.name, str(body.get_groups()))
		
		if body.is_in_group("obstacle"):
			var node: Node = body
			print(str(node.get_path()))
			if str(node.get_path()).contains("LongObstacle") == true:
				drown_sound.play()s
			elif str(node.get_path()).contains("Ground") == true:
				fall_sound.play()
			else :
				hit_sound.play()
			global.player_reset(self)
			print("ahhhh almost almost")
			global.nb_of_deaths += 1

		if body.is_in_group("victory"):
			if victory_sound_played == false:
				victory_sound.play()
				victory_sound_played = true
			victory_control.show()
			main_menu.hide()
			hud.hide()
