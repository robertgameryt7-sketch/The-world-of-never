extends Node

signal jump_key_was_pressed(is_true: bool)

var key_up: StringName = &"move_up"

func perform_movement_value_on_the_y_axis() -> void:
	jump_key_was_pressed.emit(Input.is_action_pressed(key_up))

func is_jump_help() -> bool:
	return Input.is_action_pressed(key_up)
