extends Node
class_name SpriteLogicScript

@export var movement_x: Node 
@export var animated_sprite_2d: AnimatedSprite2D

var animations_cases: Dictionary = {
	
}

func _ready() -> void:
	movement_x.emit_new_direction.connect(guide_the_entity_correctly)
	movement_x.send_animation.connect(call_the_corresponding_case)


func guide_the_entity_correctly(flip_h_value: bool) -> void:
	animated_sprite_2d.flip_h = flip_h_value

func call_the_corresponding_case(emitted_node: AnimationsGroups.Groups, key_value: StringName) -> void:
	if animations_cases.has(emitted_node):
		var animations_group: Dictionary = animations_cases[emitted_node]
		if animations_group.has(key_value):
			animations_group[key_value].call(animated_sprite_2d, key_value)
