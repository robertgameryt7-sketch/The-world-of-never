extends LandEntities
class_name Player

@onready var movement_x: Node2D = %MovementX
@onready var movement_y: Node2D = %MovementY
@onready var keypress_movement_y: Node = %KeypressMovementY
@onready var gravity_logic: Node2D = %GravityLogic

func _ready() -> void:
	movement_x.emit_new_movement.connect(func(new_movement) -> void:
		print(new_movement)
		velocity.x = new_movement)
	keypress_movement_y.jump_key_was_pressed.connect(prepare_jump)
	keypress_movement_y.jump_key_has_stopped_being_pressed.connect(func() -> void: movement_y.the_entity_is_not_jumping(self))
	movement_y.send_movement.connect(func(new_movement) -> void: velocity.y = new_movement)
	gravity_logic.send_gravity.connect(func(weight) -> void: velocity.y *= weight)


func prepare_jump(value: bool) -> void:
	if value == true:
		movement_y.init_jump(self)

func _physics_process(_delta: float) -> void:
	move_and_slide()
