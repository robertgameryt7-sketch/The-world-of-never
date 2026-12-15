extends CharacterBody2D
class_name LandEntities

signal start_gravity(body: CharacterBody2D, on_floor: bool, delta: float)

func _process(delta: float) -> void:
	send_data_to_apply_gravity(delta)

func send_data_to_apply_gravity(delta) -> void:
	var on_floor: bool = is_on_floor()
	start_gravity.emit(self, on_floor, delta)
