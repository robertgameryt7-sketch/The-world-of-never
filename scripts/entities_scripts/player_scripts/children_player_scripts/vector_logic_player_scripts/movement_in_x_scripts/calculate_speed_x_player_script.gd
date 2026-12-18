extends CalculateVelocityX

@onready var key_press_movement_x: Node = %KeypressMovementX

func _get_signal_connections() -> Dictionary:
	return {
		GlobalNodeGroups.Groups.KEYPRESS_MOVEMENT_X: {
			key_press_movement_x.send_sprint_state: set_sprinting,
	}
}
