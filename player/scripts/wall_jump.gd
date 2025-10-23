extends PlayerState

func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	$WallJumpTimer.start()

	print(player.direction[0])

	player.velocity.x = 400 * -player.direction.x
	player.velocity.y = -500

func physics_update(_delta: float) -> void:
	# player.velocity.y += player.GRAVITY * _delta / 2
	player.move_and_slide()


func _on_wall_jump_timer_timeout() -> void:
	finished.emit(states_map["fall"])
	

