class_name State
extends Node

var jump_count = 0

@warning_ignore("unused_signal")
signal finished (next_state_path: String, data: Dictionary)

@warning_ignore("unused_parameter")
func enter (previous_state_path: String, data: Dictionary = {}) -> void:
	pass

func exit () -> void:
	pass

func handle_input (_event: InputEvent) -> void:
	pass

func update (_delta: float) -> void:
	pass

func physics_update(_delta: float) -> void:
	pass
