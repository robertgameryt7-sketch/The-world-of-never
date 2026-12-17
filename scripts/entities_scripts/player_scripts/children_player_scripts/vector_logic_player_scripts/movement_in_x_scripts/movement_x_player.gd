extends Node2D

@warning_ignore("unused_signal")
signal player_moved(new_movement: float, animation: StringName)
signal emit_new_direction(new_direction: bool)
signal send_animation(groups: AnimationsGroups.Groups, animation: StringName)

@onready var keypress_movement_logic: Node = %KeypressMovementX
@onready var calculate_speed_x: Node = %CalculateSpeedX

#const SPEED_VALUES: Dictionary = {
		#50: &"walk",
		#100: &"run",
		#25: &"slow",
		#0: &"idle"
#}

func _ready() -> void:
	keypress_movement_logic.send_movement_x_address.connect(calculate_new_player_move)
	#keypress_movement_logic.send_sprint_state.connect(change_speed)

func calculate_new_player_move(movement_direction: float) -> void:
	var new_direction = Vector2(movement_direction, 0)
	if new_direction != null:
		if new_direction.x != 0.0:
			check_direction(movement_direction)
			var new_movement = new_direction.x * base_speed
			#verifier_current_speed(new_movement)
			player_moved.emit(new_movement)
		elif new_direction.x == 0.0:
			#verifier_current_speed(new_direction.x)
			player_moved.emit(new_direction.x)

#func verifier_current_speed(current_velocity: float) -> void:
	#for value in SPEED_VALUES:
		#if value == absf(current_velocity):
			#send_animation.emit(AnimationsGroups.Groups.MOVEMENT_X, SPEED_VALUES[value])

#func change_speed(new_speed) -> void:
	#base_speed = new_speed

func check_direction(movement_direction: float) -> void:
	if movement_direction == 1.0:
		emit_new_direction.emit(false)
	elif movement_direction == -1.0:
		emit_new_direction.emit(true)
