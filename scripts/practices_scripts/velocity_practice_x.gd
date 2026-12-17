# _velocity_x_practice
extends Node2D

@warning_ignore("unused_signal")
signal player_moved(new_movement: float, animation: StringName)
signal emit_new_direction(new_direction: bool)
signal send_animation(groups: AnimationsGroups.Groups, animation: StringName)

const SPRINT_SOURCE: StringName = &"sprint"
const SPRINT_MULTIPLIER: float = 2.0

@onready var keypress_movement_logic: Node = %KeypressMovementX

@export var base_speed: float = 50.0

var _direction: float = 0.0
var _speed_modifiers: Dictionary[StringName, float] = {}

func _ready() -> void:
	keypress_movement_logic.send_movement_x_address.connect(calculate_new_player_move)
	keypress_movement_logic.send_sprint_state.connect(set_sprinting)

func calculate_new_player_move(movement_direction: float) -> void:
	_direction = movement_direction
	apply_movement()

func set_sprinting(is_sprinting: bool) -> void:
	if is_sprinting:
		set_speed_modifier(SPRINT_SOURCE, SPRINT_MULTIPLIER)
	else:
		remove_speed_modifier(SPRINT_SOURCE)

func set_speed_modifier(source: StringName, multiplier: float) -> void:
	_speed_modifiers[source] = multiplier
	apply_movement()

func remove_speed_modifier(source: StringName) -> void:
	if _speed_modifiers.erase(source):
		apply_movement()

func get_current_speed() -> float:
	var final_speed: float = base_speed
	for multiplier: float in _speed_modifiers.values():
		final_speed *= multiplier
	return final_speed

func apply_movement() -> void:
	if _direction != 0.0:
		check_direction(_direction)
	player_moved.emit(_direction * get_current_speed())
	send_animation.emit(AnimationsGroups.Groups.MOVEMENT_X, get_animation_key())

func get_animation_key() -> StringName:
	if _direction == 0.0:
		return &"idle"
	if _speed_modifiers.has(SPRINT_SOURCE):
		return &"run"
	return &"walk"

func check_direction(movement_direction: float) -> void:
	if movement_direction == 1.0:
		emit_new_direction.emit(false)
	elif movement_direction == -1.0:
		emit_new_direction.emit(true)