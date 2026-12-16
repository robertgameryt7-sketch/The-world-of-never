extends Node2D
class_name  GravityLogic

signal send_pressure(pressure: float,)

@export var gravity: float = 1200.0
@export var fall_gravity_multiplier: float = 1.5

func apply_gravity(current_velocity_y, delta: float) -> float:
	return current_velocity_y + gravity * get_gravity_multiplier(current_velocity_y)  * delta

func get_gravity_multiplier(current_velocity_y: float) -> float:
	if current_velocity_y > 0.0:
		return  fall_gravity_multiplier
	return 1.0
