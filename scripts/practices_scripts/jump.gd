class_name JumpLogic
extends Node

@export var jump_impulse: float = -480.0
@export var max_hold_time: float = 0.22
@export var jump_cut_multiplier: float = 0.45
@export var gravity: float = 1200.0
@export var fall_gravity_multiplier: float = 1.5 # Total de la gravedad si se aplica 1800 
@export var cut_gravity_multiplier: float = 2.0 # 2400 aún mas pesada la gravedad

# Variable que guarda la cantidad total de segundo en la cual el jugador estuvo en el aire
var hold_time: float = 0.0

# Tiempo en el cual el jugador mantuvo presionada la tecla de salto
var air_time: float = 0.0

# Variable la cual examina
var is_holding_jump: bool = false

var is_variable_jumping: bool = false

func step_jump(body: CharacterBody2D, action_name: String = "jump") -> float:
	# Obtenemos el delta de físicas actual desde este Node sin depender de recibirlo
	var dt: float = get_physics_process_delta_time()
	# Obtenemos el metodo is_on_floor proviniente del characterBody2D
	var on_floor: bool = body.is_on_floor()

	# Llamamos a la función update_timers
	_update_timers(dt, on_floor, action_name)
	_handle_jump_start(body, on_floor, action_name)
	_handle_jump_release(body, action_name)
	_apply_gravity(body, on_floor, dt)

	return body.velocity.y
# Esta función se encarga de actualizar los tiempos de salto en el aire del jugador para utilizarlo en una respectiva logica en otra parte del código:
# TIEMPOS QUE GUARDA Y MANIPULA (VARIABLES_DE_TIEMPO):
# air_time: El tiempo total en el cual el jugador estuvo en el aire al presionar la tecla de espacio.
# hold_time: Tiempo total pero el cual el jugador mantuvo presionada la tecla de espacio hasta el límite
# Modifica la variable "is_variable_jumping"
# Modifica la variable "is_holding_jump"

func _update_timers(dt: float, on_floor: bool, action_name: String) -> void:
	# Si es que el jugador no se encuentra en el aire, reiniciamos el temporizador y volvemos falso a la variable is_variable_jumping
	if on_floor:
		air_time = 0.0
		is_variable_jumping = false
	# Si el jugador si se encuentra en el aire iniciamos el temporizador aumentadole el valor de delta cada frame
	else:
		air_time += dt
	# Si es que el jugador acaba de presionar la tecla de salto, reiniciamos el temporizador y volvemos true a la variable "is_holding_jump"
	if Input.is_action_just_pressed(action_name):
		hold_time = 0.0
		is_holding_jump = true

# Si es que la variable is_holding_jump es true y el jugador sigue presionando la tecla de salto.
# Aumentamos el valor del hold_time con delta poniendo como limite la variable max_hold_time
	if is_holding_jump and Input.is_action_pressed(action_name):
		# Limitamos hold_time a max_hold_time para no pasar el tope de pulsación
		hold_time = min(hold_time + dt, max_hold_time)
# Si es que el jugador acaba soltando la tecla de Jump entonces cambiamos el valor de la variable is_holding_jump a false y así mismo la variable que examina el tiempo en el aire "hold_time".
	if Input.is_action_just_released(action_name):
		is_holding_jump = false
		hold_time = 0.0

func _handle_jump_start(body: CharacterBody2D, on_floor: bool, action_name: String) -> void:
	# Cláusula de guarda: solo iniciamos salto si tocamos el suelo y se acaba de pulsar
	if not on_floor or not Input.is_action_just_pressed(action_name):
		return
	# Si pasamos a estas lineas de código significa que el jugador se encuentre en el piso acaba de presionar la tecla de "jump en ese mismo frame"
	body.velocity.y = jump_impulse
	is_variable_jumping = true

func _handle_jump_release(body: CharacterBody2D, action_name: String) -> void:
	# Si es que el jugador deja de presionar la tecla de Jump, cortamos la velocidad y verificando si es que la variable "is_variable_jumping" es igual a true y  la velocidad del cuerpo en el eje y es un número negativo (lo cual significa todo esto en conjunto que el jugador se encuentra en el aire) para entonces aplicar una gravedad mucha mas fuerte contra el piso
	if  Input.is_action_just_released(action_name):
		if is_variable_jumping and body.velocity.y < 0.0:
			body.velocity.y *= jump_cut_multiplier
		is_variable_jumping = false

func _apply_gravity(body: CharacterBody2D, on_floor: bool, dt: float) -> void:
	# Si es que estamos en el suelo y nuestra velocidad en y es mayor a 0 (lo cual en conjunto significa que el jugador no esta en el aire). Realizamos un return.
	
	if on_floor and body.velocity.y >= 0.0:
		return

	var current_gravity: float = gravity

# Si la posición del jugador en el eje y es mayor a 8
	if body.velocity.y > 0.0:
		# Cayendo: más gravedad para un aterrizaje firme estilo Mario
		current_gravity *= fall_gravity_multiplier
	elif not is_holding_jump and is_variable_jumping:
		# Soltó el botón mientras subía: frena con gravedad extra
		current_gravity *= cut_gravity_multiplier
	# La velocidad en el eje y del cuerpo siempre va a a estar empujada para abajo cada frame
	body.velocity.y += current_gravity * dt
