extends Node
class_name  CalculateVelocityX

signal aplicate_new_velocity(new_velocity: float)

const SPRINT_SOURCE: StringName = &"sprint"
const SPRINT_MULTIPLIER: float = 2.0

@export var script_call: Dictionary

@export var base_speed: float = 50.00

var _speed_modifiers: Dictionary[StringName, float] = {}

#func _ready() -> void:
	#key_press_movement_x.send_sprint_state.connect(set_sprinting)

func set_sprinting(is_sprinting: bool) -> void:
	if is_sprinting:
		set_speed_modifier(SPRINT_SOURCE, SPRINT_MULTIPLIER)
	else:
		remove_speed_modifier(SPRINT_SOURCE)

func set_speed_modifier(source: StringName, multiplier: float) -> void:
	_speed_modifiers[source] = multiplier
	aplicate_new_velocity.emit()

func remove_speed_modifier(source: StringName) -> void:
	if _speed_modifiers.erase(source):
		aplicate_new_velocity.emit()

func calculate_actual_velocity() -> float:
	var final_speed: float = base_speed
	for multiplier: float in _speed_modifiers.values():
		final_speed *= multiplier
	return final_speed
