extends CharacterBody3D

@export var speed := 2.5
@export var stop_distance := 1.5

var player: Node3D

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if player == null:
		return

	var direction = player.global_position - global_position
	direction.y = 0

	var distance = direction.length()
	if distance > stop_distance:
		direction = direction.normalized()
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()
