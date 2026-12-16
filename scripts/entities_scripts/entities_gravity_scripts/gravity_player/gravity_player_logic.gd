extends GravityLogic

@onready var movement_y: Node = %MovementY


@export var gravity_cut_multiplier: float = 2.0


func _ready() -> void:
	movement_y.apply_enhanced_gravity.connect(apply_gravity_cut)

func apply_gravity_cut(current_velocity_y) -> void:
	var is_rising: bool = current_velocity_y < 0.0
	
	#var new_pressure = position.y * gravity_cut_multiplier
	#send_pressure.emit(new_pressure)
