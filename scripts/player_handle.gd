extends CharacterBody3D


const SPEED = 20.0
const JUMP_VELOCITY = 4.5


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
		
		#print("Collided with: ", body.name)
		
		if body.is_in_group("obstacle"):
			position = global.base_position
			velocity = Vector3(0, 0, 0)
			rotation = Vector3(0, deg_to_rad(180), 0)
			
			print("ahhhh almost almost")
			global.nb_of_deaths += 1
