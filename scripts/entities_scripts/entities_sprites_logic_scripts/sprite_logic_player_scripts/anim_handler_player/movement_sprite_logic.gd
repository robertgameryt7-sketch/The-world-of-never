extends Node

const ANIMATION_NAMES: Dictionary = {
	&"idle": &"idle",
	&"walk": &"walk",
	 &"run": &"run"
}

func switch_to_motion_animation(animated_sprite_2d: AnimatedSprite2D, animation_to_play: StringName) -> void:
	if  not ANIMATION_NAMES.has(animation_to_play):
		return
	var animation_name: StringName = ANIMATION_NAMES[animation_to_play]
	if  animated_sprite_2d.animation  == animation_name:
		return	
	animated_sprite_2d.play(animation_name)
