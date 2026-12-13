extends Node

signal send_movement_x_address(direction: float)

func perform_movement_value_on_the_x_axis() -> void:
	print("Acaba de llegar el mensaje de respuesta de tecla en el eje x")
	var new_movement_direction: float = Input.get_axis("move_left", "move_right")
	send_movement_x_address.emit(new_movement_direction)
