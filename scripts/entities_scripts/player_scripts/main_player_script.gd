extends LandEntities
class_name Player

@onready var movement_x: Node2D = %MovementX
@onready var movement_y: Node2D = %MovementY
@onready var gravity_logic: Node2D = %GravityLogic

func ready() -> void:
	movement_x.emit_new_movement.connect(func(new_movement) -> void: velocity.x = new_movement)
	movement_y.jump_key_was_pressed.connect(prepare_jump)
	movement_y.the_key_has_stopped_being_pressed.connect(func() -> void: movement_y.the_entity_is_not_jumping(self))
	movement_y.send_movement.connect(func(new_movement) -> void: velocity.y = new_movement)
	gravity_logic.send_gravity.connect(func(weight) -> void: velocity.y *= weight)


func prepare_jump(value: bool) -> void:
	if value == true:
		movement_y.init_jump(self)

func _physics_process(_delta: float) -> void:
	move_and_slide()
