extends CharacterBody2D

#signal send_parental_data(node: CharacterBody2D)

@onready var movement_x: Node = %MovementX
@onready var movement_y: Node = %MovementY

func ready() -> void:
	movement_x.emit_new_movement.connect(func(new_movement) -> void: velocity.x = new_movement)
	movement_y.jump_key_was_pressed.connect(prepare_jump)

func prepare_jump(value: bool) -> void:
	if value == true:
		movement_y.init_jump(self)


func _physics_process(_delta: float) -> void:
	move_and_slide()
