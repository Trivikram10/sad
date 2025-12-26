extends CharacterBody3D

# --- Movement ---
@export var speed := 5.0
@export var rotation_speed := 8.0
@export var gravity := 9.8
@export var mouse_sensitivity := 0.003

# --- Player State ---
enum ColorType { NONE, RED, BLUE }
var current_color = ColorType.NONE
var stored_colors = []
var health = 3

@onready var camera = $Camera3D
var camera_pitch := 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	add_to_group("player")

func _physics_process(delta):
	# --- Input ---
	var input_dir = Vector3.ZERO
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_dir.z = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")

	if input_dir.length() > 0:
		input_dir = input_dir.normalized()

		# Camera-relative movement
		var cam_basis = camera.global_transform.basis
		var forward = -cam_basis.z
		forward.y = 0
		forward = forward.normalized()
		var right = cam_basis.x
		right.y = 0
		right = right.normalized()

		var move_dir = (right * input_dir.x + forward * input_dir.z).normalized()

		# Smooth rotation toward movement
		var target_yaw = atan2(move_dir.x, move_dir.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, rotation_speed * delta)

		# Apply movement
		velocity.x = move_dir.x * speed
		velocity.z = move_dir.z * speed
	else:
		velocity.x = 0
		velocity.z = 0

	# Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0

	move_and_slide()

func _unhandled_input(event):
	# Mouse look
	if event is InputEventMouseMotion:
		rotation.y -= event.relative.x * mouse_sensitivity
		camera_pitch -= event.relative.y * mouse_sensitivity
		camera_pitch = clamp(camera_pitch, deg_to_rad(-80), deg_to_rad(80))
		camera.rotation.x = camera_pitch

	# Switch colors
	if event is InputEventKey and event.pressed:
		if event.scancode == KEY_Q and ColorType.RED in stored_colors:
			current_color = ColorType.RED
		elif event.scancode == KEY_E and ColorType.BLUE in stored_colors:
			current_color = ColorType.BLUE

# --- Health & Damage ---
func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

func die():
	get_tree().reload_current_scene()

# --- Collect Shard ---
func collect_shard(shard_color):
	current_color = shard_color
	if shard_color not in stored_colors:
		stored_colors.append(shard_color)
