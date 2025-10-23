extends PlayerState


func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	pass

func physics_update(_delta: float) -> void:
	player.velocity.y += player.GRAVITY * _delta
	var direction = Input.get_axis("move_left", "move_right")


	if direction < 0:
		player.direction = Vector2.LEFT
	else: 
		player.direction = Vector2.RIGHT
	player.velocity.x = player.SPEED * direction
	player.move_and_slide()

	# goto idle if on floor
	if player.is_on_floor():
		print("Play on floor: Fall -> "+ str(player.is_on_floor()))
		player.first_jump = true
		finished.emit(states_map["idle"])

	elif player.is_on_wall() and (Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right")):
		finished.emit(states_map["wall_grab"])
	elif Input.is_action_just_pressed("dash"):
		finished.emit(states_map["dash"])
	# elif Input.is_action_just_pressed("jump") and player.first_jump:
	# 	finished.emit(states_map["jump"])
	return
