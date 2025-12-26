extends Node3D

@onready var mesh := get_parent().get_node("MeshInstance3D")

func _ready():
	ColorState.connect("color_changed", _on_color_changed)
	_update_color(ColorState.current_color)

func _on_color_changed(new_color):
	_update_color(new_color)

func _update_color(color):
	var mat := StandardMaterial3D.new()

	match color:
		ColorState.ColorType.GRAY:
			mat.albedo_color = Color.GRAY
		ColorState.ColorType.RED:
			mat.albedo_color = Color.RED
		ColorState.ColorType.BLUE:
			mat.albedo_color = Color.BLUE
		ColorState.ColorType.WHITE:
			mat.albedo_color = Color.WHITE

	mesh.material_override = mat
