extends Node

signal jump_key_was_pressed(is_true: bool)
signal the_key_has_stopped_being_pressed()

@onready var keypress_logic: Node = %KeypressLogicScript

var key_up: StringName = &"move_up"

func _ready() -> void:
	keypress_logic.a_key_has_just_been_released.connect(func(key_name) -> void:
		if key_name == key_up:
			the_key_has_stopped_being_pressed.emit()
		pass)

func perform_movement_value_on_the_y_axis() -> void:
	jump_key_was_pressed.emit(Input.is_action_pressed(key_up))

func the_jump_key_has_just_been_pressed() -> bool:
	return Input.is_action_just_pressed(key_up)

func the_jump_key_is_no_longer_being_pressed() -> bool:
	var keep_pressing: bool = Input.is_action_just_released(key_up)
	return keep_pressing
