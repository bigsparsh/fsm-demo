extends PlayerState


func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	# play attack animation
	if player.direction == Vector2.LEFT:
		$HitboxLeft.disable = false
	pass

func physics_update(delta: float) -> void:
	player.velocity.y += player.GRAVITY * delta
	pass


func _on_hit_box_left_body_entered(body: Node2D) -> void:
	print(body)

