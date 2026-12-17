extends GravityLogic


@onready var keypress_movement_y: Node = %KeypressMovementY

@export var gravity_cut_multiplier: float = 2.0

var cut_gravity_multiplier: float = 2.0

func get_gravity_multiplier(current_velocity_y) -> float:
	var is_rising: bool = current_velocity_y < 0.0
	if is_rising and not keypress_movement_y.is_jump_help:
		return gravity_cut_multiplier
	return super(current_velocity_y)
