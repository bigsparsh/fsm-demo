extends PlayerState

var DASH_ENABLED := true


func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	# if player.is_on_wall():
	# 	finished.emit(states_map["wall_grab"])
	if DASH_ENABLED:
		if previous_state_path == states_map["wall_grab"]:
			player.velocity.x = 1000 * -player.direction.x
		else:
			player.velocity.x = 1000 * player.direction.x
		DASH_ENABLED = false
		$DashTimer.start()
		$DashCooldown.start()
	else:
		finished.emit(states_map["fall"])

func physics_update(_delta: float) -> void:
	player.velocity.y = 0.0
	player.move_and_slide()


func _on_dash_timer_timeout() -> void:
	finished.emit(states_map["fall"])


func _on_dash_cooldown_timeout() -> void:
	DASH_ENABLED = true
