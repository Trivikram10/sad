extends Node

func _process(_delta):
	if Input.is_action_just_pressed("color_red"):
		ColorState.set_color(ColorState.ColorType.RED)

	if Input.is_action_just_pressed("color_blue"):
		ColorState.set_color(ColorState.ColorType.BLUE)
