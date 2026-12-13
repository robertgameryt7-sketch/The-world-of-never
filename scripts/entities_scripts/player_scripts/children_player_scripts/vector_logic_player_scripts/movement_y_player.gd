extends Node

@onready var keypress_movement_y: Node = %KeypressMovementY

const AIR_MAX_TIME: float = 0.25
const jump_impulse: float = -480.0

# Esta variable determina si es que la tecla de salto se encuentra presionada en este instante.
var is_jumping: bool = false
# Esta variable determina si la entidad se encuentra en el aire
var entity_is_in_the_air: bool = false
var air_time: float = 0.0
# Mide cuanto tiempo el jugador se encuentra en el aire sin importar el maximo que sostiene la variable air_max_time
var hold_time: float = 0.0



func _ready() -> void:
	keypress_movement_y.the_key_has_stopped_being_pressed.connect(the_entity_is_not_jumping)

func init_jump(body: CharacterBody2D) -> void:
	var delta = get_physics_process_delta_time()
	var on_floor = body.is_on_floor()
	hold_time = 0.0
	is_jumping = true
	update_total_time_on_air(delta, on_floor)
	update_time_in_the_air(delta)
	jump_start_verification(body)

func the_entity_is_not_jumping() -> void:
	is_jumping = false
	hold_time = 0.0
	just_released_jump()

func just_released_jump() -> void:
	#if air_time == true and 
	pass

func update_total_time_on_air(delta: float, on_floor) -> void:
	if on_floor == true:
		air_time = 0.0
		entity_is_in_the_air = false
	else: 
		air_time += delta

func update_time_in_the_air(delta: float) -> void:
	if is_jumping == true:
		hold_time = min(hold_time + delta,  AIR_MAX_TIME)

func jump_start_verification(body: CharacterBody2D) -> void:
	if hold_time <= AIR_MAX_TIME:
		body.velocity.y += jump_impulse
		entity_is_in_the_air = true
