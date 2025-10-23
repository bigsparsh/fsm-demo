extends Node

func _on_dash_btn_pressed() -> void:
	Input.action_press("dash")
	Input.action_release("dash")


func _on_jump_btn_pressed() -> void:
	Input.action_press("jump")
	Input.action_release("jump")


func _on_move_right_btn_pressed() -> void:
	Input.action_press("move_right")
	Input.action_release("move_right")

func _on_move_left_btn_pressed() -> void:
	Input.action_press("move_left")
	Input.action_release("move_left")


