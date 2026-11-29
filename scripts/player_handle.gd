extends CharacterBody3D


const SPEED = 8.0
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:
	## Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var input_dir := Input.get_vector("left", "right", "up", "down")
	
	rotate_y(input_dir.x * delta)
	
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()
	for index in get_slide_collision_count():
		var collision := get_slide_collision(index)
		var body := collision.get_collider()
		
		#if (body.name != "Road Hitbox"):
			#print("Collided with: ", body.name)
		
		if body.is_in_group("obstacle"):
			position = global.base_position
			velocity = Vector3(0, 0, 0)
			rotation = Vector3(0, deg_to_rad(180), 0)
			
			print("ahhhh almost almost")
			global.nb_of_deaths += 1
