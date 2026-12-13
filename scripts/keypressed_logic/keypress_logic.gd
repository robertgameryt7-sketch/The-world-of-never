extends Node

signal a_key_has_just_been_released(name: StringName)

@onready var key_press_movement_x: Node = %KeypressMovementX
@onready var key_press_movement_y: Node = %KeypressMovementY

var actions: Dictionary = {}

func _ready() -> void:
	actions = {
		&"move_left": key_press_movement_x.perform_movement_value_on_the_x_axis,
		&"move_right": key_press_movement_x.perform_movement_value_on_the_x_axis,
		&"move_up": key_press_movement_y.perform_movement_value_on_the_y_axis 
	}

func _unhandled_input(event: InputEvent) -> void:
	for keys_group: StringName in actions:
		if event.is_action_released(keys_group):
			a_key_has_just_been_released.emit(keys_group)
		if event.is_action_pressed(keys_group) or event.is_action_released(keys_group):
			actions[keys_group].call()
