extends Node

@onready var key_press_movement_x: Node = %KeypressMovementX
@onready var key_press_movement_y: Node = %KeypressMovementY

var actions: Dictionary = {}

var _callbacks_by_action: Dictionary[StringName, Callable] = {}

func _ready() -> void:
	actions = {
		GlobalNodeGroups.Groups.MOVEMENT_X: {
			&"move_left": key_press_movement_x.perform_movement_value_on_the_x_axis,
			&"move_right": key_press_movement_x.perform_movement_value_on_the_x_axis,
			&"move_fast": key_press_movement_x.prepare_increased_speed
			},
		GlobalNodeGroups.Groups.MOVEMENT_Y: {
			&"move_up": key_press_movement_y.perform_movement_value_on_the_y_axis, 
		}
	}
	_construct_the_calls_for_each_callback()

func _construct_the_calls_for_each_callback() -> void:
	for group: GlobalNodeGroups.Groups in actions:
		var group_actions: Dictionary = actions[group]
		for action: String in group_actions:
			_callbacks_by_action[action] = group_actions[actions]


func _input(event: InputEvent) -> void:
	if event.is_echo():
		return
	for action in _callbacks_by_action:
		if event.is_action_pressed(action) or event.is_action_released(action):
			_callbacks_by_action[action].call()
