extends Node

signal jump_key_was_pressed(is_true: bool)



var key_up: StringName = &"move_up"

func perform_movement_value_on_the_y_axis() -> void:
	jump_key_was_pressed.emit(Input.is_action_pressed(key_up))


func the_jump_key_has_just_been_pressed() -> bool:
	return Input.is_action_just_pressed(key_up)

func the_jump_key_is_no_longer_being_pressed() -> bool:
	var keep_pressing: bool = Input.is_action_just_released(key_up)
	return keep_pressing
