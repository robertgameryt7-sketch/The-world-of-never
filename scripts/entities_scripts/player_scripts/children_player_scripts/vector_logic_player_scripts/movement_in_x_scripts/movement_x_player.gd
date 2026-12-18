extends Node2D

signal player_moved(new_movement: float)
signal emit_new_direction(new_direction: bool)

@onready var keypress_movement_logic: Node = %KeypressMovementX
@onready var calculate_speed_x: Node = %CalculateSpeedX

func _ready() -> void:
	keypress_movement_logic.send_movement_x_address.connect(calculate_new_player_move)

func calculate_new_player_move(movement_direction: float) -> void:
	var new_direction = Vector2(movement_direction, 0)
	if new_direction != null:
		if new_direction.x != 0.0:
			check_direction(movement_direction)
			var current_speed: float = calculate_speed_x.calculate_actual_velocity()
			var new_movement = new_direction.x * current_speed
			calculate_speed_x.verifier_current_speed(new_movement)
			player_moved.emit(new_movement)
		elif new_direction.x == 0.0:
			calculate_speed_x.verifier_current_speed(new_direction.x)
			player_moved.emit(new_direction.x)

func check_direction(movement_direction: float) -> void:
	if movement_direction == 1.0:
		emit_new_direction.emit(false)
	elif movement_direction == -1.0:
		emit_new_direction.emit(true)
