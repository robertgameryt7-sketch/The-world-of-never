extends CharacterBody2D
class_name LandEntities

@export var gravity_logic: Node2D

func _physics_process(delta: float) -> void:
	send_data_to_apply_gravity(delta)
	move_and_slide()

func send_data_to_apply_gravity(delta) -> void:
	if is_on_floor() and velocity.y >= 0.0:
		return
	velocity.y  = gravity_logic.apply_gravity(velocity.y,  delta) 
