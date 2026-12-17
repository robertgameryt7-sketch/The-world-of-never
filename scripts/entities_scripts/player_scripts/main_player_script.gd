extends LandEntities
class_name ParentPlayerScript

@onready var movement_x: Node2D = %MovementX
@onready var movement_y: Node2D = %MovementY
@onready var keypress_movement_y: Node = %KeypressMovementY


func _ready() -> void:
	movement_x.player_moved.connect(func(new_movement) -> void: velocity.x = new_movement)
	keypress_movement_y.jump_key_was_pressed.connect(prepare_jump)
	movement_y.send_movement.connect(func(new_movement) -> void: velocity.y = new_movement)


func prepare_jump(is_pressed: bool) -> void:
	if is_pressed == true:
		movement_y.init_jump(self)
