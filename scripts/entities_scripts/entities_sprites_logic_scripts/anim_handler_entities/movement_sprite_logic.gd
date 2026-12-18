extends Node
class_name MovementSpriteLogic

signal send_current_animation_x(groups: GlobalNodeGroups.Groups, animation: StringName)

@onready var movement_X: Node2D = %MovementX

@export var speed_values: Dictionary = {}

@export var animation_names: Dictionary = {
	&"idle": &"idle",
	&"walk": &"walk",
}

func verifier_current_speed(current_speed: float) -> void:
	for value in speed_values:
		if value == absf(current_speed):
			send_current_animation_x.emit(GlobalNodeGroups.Groups.MOVEMENT_SPRITE_LOGIC, speed_values[value])

func switch_to_motion_animation(animated_sprite_2d: AnimatedSprite2D, animation_to_play: StringName) -> void:
	if  not animation_names.has(animation_to_play):
		return
	var animation_name: StringName = animation_names[animation_to_play]
	if  animated_sprite_2d.animation  == animation_name:
		return
	animated_sprite_2d.play(animation_name)
