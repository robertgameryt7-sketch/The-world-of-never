extends Node

@onready var keypress_movement_y: Node = %KeypressMovementY

const AIR_MAX_TIME: float = 0.25

var is_jumping: bool = false
var entity_is_in_the_air: bool = false
var air_time: float = 0.0
# Mide cuanto tiempo el jugador se encuentra en el aire sin importar el maximo que sostiene la variable air_max_time
var hold_time: float = 0.0

func init_jump(_body: CharacterBody2D) -> void:
	var delta = get_physics_process_delta_time()
	hold_time = min(hold_time + delta,  AIR_MAX_TIME)
	is_jumping = true
	#hold_time = min(hold_time + )
	#var _delta = get_physics_process_delta_time()
	#var  _on_floor = body.is_on_floor()


func update_time_in_the_air() -> void:
	pass

func update_timers(delta: float, on_floor) -> void:
	if on_floor == true:
		air_time = 0.0
		entity_is_in_the_air = false
	else: 
		air_time += delta

func the_key_was_pressed_now() -> void:
	if keypress_movement_y.the_jump_key_has_just_been_pressed():
		hold_time = 0.0
		is_jumping = true
	#if is_jumping and 
