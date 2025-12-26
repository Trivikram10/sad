extends Node3D

@export var object_color := ColorState.ColorType.RED
@onready var collider := $CollisionShape3D

func _ready():
	ColorState.connect("color_changed", _update_state)
	_update_state(ColorState.current_color)

func _update_state(player_color):
	collider.disabled = player_color != object_color
