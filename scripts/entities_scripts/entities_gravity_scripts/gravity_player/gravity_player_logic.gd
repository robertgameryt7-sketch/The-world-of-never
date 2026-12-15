extends GravityLogic

signal send_gravity(weight: Vector2)

@onready var movement_y: Node = %MovementY

@export var gravity_cut_multiplier: float = 0.45

func _ready() -> void:
	movement_y.apply_gravity.connect(apply_gravity_cut)

func apply_gravity_cut() -> void:
	print("apply_gravity_cut")
	var new_pressure = position.y * gravity_cut_multiplier
	send_gravity.emit(new_pressure)
