extends PlayerState

func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	# play walk animation here
	pass

func physics_update(_delta: float) -> void:
	var direction = Input.get_axis("move_left", "move_right")
	if direction < 0:
		player.direction = Vector2.LEFT
	else: 
		player.direction = Vector2.RIGHT

	player.velocity.y += player.GRAVITY * _delta
	player.velocity.x = player.SPEED * direction
	player.move_and_slide()
	if Input.is_action_just_released("move_right") or Input.is_action_just_released("move_left"):
		finished.emit(states_map["idle"])
	elif Input.is_action_just_pressed("jump"):
		finished.emit(states_map["jump"])
	elif Input.is_action_just_pressed("dash"):
		finished.emit(states_map["dash"])
