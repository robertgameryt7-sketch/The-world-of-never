extends Node2D

signal send_movement(new_position: Vector2)
signal apply_gravity
signal apply_enhanced_gravity

@onready var keypress_movement_y: Node = %KeypressMovementY

const AIR_MAX_TIME: float = 0.25
const jump_impulse: float = -480.0

# Esta variable determina si es que la tecla de salto se encuentra presionada en este instante.

var is_jumping: bool = false

# Esta variable determina si la entidad se encuentra en el aire

var is_in_air: bool = false:
	set(new_bool):
		new_bool = is_in_air
		if not is_jumping and is_in_air:
			apply_enhanced_gravity.emit()

var air_time: float = 0.0

# Mide cuanto tiempo el jugador se encuentra en el aire sin importar el maximo que sostiene la variable air_max_time
var hold_time: float = 0.0

#func _ready() -> void:
	#keypress_movement_y.the_key_has_stopped_being_pressed.connect(the_entity_is_not_jumping)

func init_jump(body: CharacterBody2D) -> void:
	var delta = get_physics_process_delta_time()
	var on_floor = body.is_on_floor()
	hold_time = 0.0
	is_jumping = true
	update_total_time_on_air(delta, on_floor)
	update_time_in_the_air(delta)
	jump_start_verification(on_floor)

func update_total_time_on_air(delta: float, on_floor) -> void:
	if on_floor == true:
		air_time = 0.0
		is_in_air = false
	else: 
		air_time += delta

func update_time_in_the_air(delta: float) -> void:
	if is_jumping == true:
		hold_time = min(hold_time + delta,  AIR_MAX_TIME)

func the_entity_is_not_jumping(body: CharacterBody2D) -> void:
	is_jumping = false
	hold_time = 0.0
	just_released_jump(body)

# Esta función se encarga observar si justo en el momento en el cual el jugador haya dejado de presionar la tecla de salto. 
# Se encontraba en el aire para aplicar una mayor gravedad de caída en el script "gravity_player_logic"

func just_released_jump(body: CharacterBody2D) -> void:
	if is_in_air and body.velocity.y < 0.0:
		apply_gravity.emit(body)

func jump_start_verification(is_on_floor: bool) -> void:
	if hold_time <= AIR_MAX_TIME and is_on_floor:
		var new_velocity_y =  position.y + jump_impulse
		send_movement.emit(new_velocity_y)
		is_in_air = true
