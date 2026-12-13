extends Control



@onready var start_button: Button = %StartButton

func ready() -> void:
	start_button.button_down.connect(start_video_level)

func start_video_level() -> void:
	pass
