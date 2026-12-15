extends Node2D
class_name  GravityLogic

signal send_pressure(pressure: float)

@export var entity: CharacterBody2D 
@export var gravity: float = 1200.0
@export var fall_gravity_multiplier: float = 1.5

func _ready() -> void:
	entity.start_gravity.connect(_apply_gravity)

func _apply_gravity(body: CharacterBody2D, on_floor: bool, delta: float) -> void:
	if on_floor and body.velocity.y >= 0.0:
		var current_gravity: float = gravity
		if body.velocity.y > 0.0:
			current_gravity *= fall_gravity_multiplier
		var new_pressure = current_gravity * delta
		send_pressure.emit(new_pressure)
