extends PlayerState

var direction:= Vector2.ZERO

func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	pass


func physics_update(_delta: float) -> void:
	player.velocity.y += player.GRAVITY * _delta
	
	var direction = Input.get_axis("move_left", "move_right")
	player.velocity.x = player.SPEED * direction

	player.move_and_slide()
	
	if player.is_on_floor():
		finished.emit(states_map["idle"])
	if Input.is_action_just_pressed("jump"):
		finished.emit(states_map["wall_jump"])
	elif Input.is_action_just_pressed("dash"):
		finished.emit(states_map["dash"])

