extends PlayerState

func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	# Play idle animation here
	pass

func physics_update(_delta: float) -> void:
	player.velocity.y += player.GRAVITY * _delta
	player.move_and_slide()

	# if in air then goto fall
	if not player.is_on_floor():
		# print("Play on floor: Idle -> "+ str(player.is_on_floor()))
		finished.emit(states_map["fall"])

	elif Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		var direction = Input.get_axis("move_left", "move_right")
		if direction < 0:
			player.direction = Vector2.LEFT
		else: 
			player.direction = Vector2.RIGHT
		finished.emit(states_map["walk"], {direction = Input.get_axis("move_left", "move_right")})
	elif Input.is_action_just_pressed("jump"):
		finished.emit(states_map["jump"]) 
	elif Input.is_action_just_pressed("dash"):
		finished.emit(states_map["dash"])
