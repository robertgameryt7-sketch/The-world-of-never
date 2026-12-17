extends Node2D

signal send_movement(impulse: float)

@onready var keypress_movement_y: Node = %KeypressMovementY

@export var jump_impulse: float = -480.0

func init_jump(body: CharacterBody2D) -> void:
	if body.is_on_floor():
		send_movement.emit(jump_impulse)
