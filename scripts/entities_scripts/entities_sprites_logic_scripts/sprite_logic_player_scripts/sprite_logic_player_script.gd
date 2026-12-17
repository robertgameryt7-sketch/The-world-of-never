extends SpriteLogicScript

@onready var movement_sprite_logic: Node = %MovementSpriteLogic

func _ready() -> void:
	super()
	animations_cases = { 
		AnimationsGroups.Groups.MOVEMENT_X: {
			"idle": movement_sprite_logic.switch_to_motion_animation,
			"walk": movement_sprite_logic.switch_to_motion_animation,
			"run": movement_sprite_logic.switch_to_motion_animation
		},
	}
