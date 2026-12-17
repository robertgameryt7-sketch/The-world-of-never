extends Node

signal send_movement_x_address(direction: float)
signal send_sprint_state(is_sprint: bool)

@export var increased_speed: Array = [50, 100] 

const possible_keystrokes: Array = [&"move_fast"]

func perform_movement_value_on_the_x_axis() -> void:
	var new_movement_direction: float = Input.get_axis("move_left", "move_right")
	send_movement_x_address.emit(new_movement_direction)

func prepare_increased_speed() -> void:
	send_sprint_state.emit(Input.is_action_pressed(possible_keystrokes[0])) 
