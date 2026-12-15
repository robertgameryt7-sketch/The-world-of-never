extends Node2D

@warning_ignore("unused_signal")
signal emit_new_movement(new_movement: float)
signal emit_new_direction(new_direction: bool)

@onready var keypress_movement_logic: Node = %KeypressMovementX

@export var speed: int = 50


func _ready() -> void:
	keypress_movement_logic.send_movement_x_address.connect(calculate_new_player_move)

func calculate_new_player_move(movement_direction: float) -> void:
	var new_direction = Vector2(movement_direction, 0)
	if new_direction != null:
		if new_direction.x != 0.0:
			check_direction(movement_direction)
			var new_movement = new_direction.x * speed
			emit_new_movement.emit(new_movement)
		elif new_direction.x == 0.0:
			print("Se cumplio este condicional ", new_direction.x)
			emit_new_movement.emit(new_direction.x)

func check_direction(movement_direction: float) -> void:
	if movement_direction == 1.0:
		emit_new_direction.emit(true)
	elif movement_direction == -1.0:
		emit_new_direction.emit(false)
