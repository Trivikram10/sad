extends Node

enum ColorType { GRAY, RED, BLUE, WHITE }

var current_color: ColorType = ColorType.GRAY

signal color_changed(new_color)

func set_color(new_color: ColorType):
	if current_color == new_color:
		return
	current_color = new_color
	emit_signal("color_changed", new_color)
