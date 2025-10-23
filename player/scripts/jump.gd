class_name Jump extends PlayerState


func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	# Play jump animation
	player.velocity.y = player.JUMP_VELOCITY

func physics_update(_delta: float) -> void:
	if not player.first_jump:
		player.emit_signal(states_map["fall"])
	player.velocity.y += player.GRAVITY *_delta
	var direction = Input.get_axis("move_left", "move_right")
	if direction < 0:
		player.direction = Vector2.LEFT
	else: 
		player.direction = Vector2.RIGHT
	player.velocity.x = player.SPEED * direction

	if Input.is_action_just_released("jump"):
		player.velocity.y *= player.JUMP_LIMITER
	player.move_and_slide()

	if player.velocity.y >= 0:
		finished.emit(states_map["fall"])
	elif Input.is_action_just_pressed("dash"):
		finished.emit(states_map["dash"])
	elif player.is_on_wall() and (Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right")):
		finished.emit(states_map["wall_grab"])
	# elif Input.is_action_just_pressed("jump") and player.first_jump: 
	# 	player.first_jump = false
	# 	finished.emit(states_map["jump"])
