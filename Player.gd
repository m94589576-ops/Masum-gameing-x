
extends CharacterBody3D

@export var walk_speed: float = 5.0
@export var run_speed: float = 8.0
@export var jump_velocity: float = 5.0
@export var mouse_sensitivity: float = 0.003

var gravity: float = 9.8
var camera_pitch: float = -0.2

@onready var camera_arm: SpringArm3D = $CameraArm

func _ready():
    gravity = float(ProjectSettings.get_setting(
        "physics/3d/default_gravity"
    ))

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Vector2(
        Input.get_action_strength("move_right") -
        Input.get_action_strength("move_left"),
        Input.get_action_strength("move_forward") -
        Input.get_action_strength("move_back")
    )

    input_dir = input_dir.normalized()

    var direction = (
        transform.basis * Vector3(input_dir.x, 0, input_dir.y)
    ).normalized()

    var speed = run_speed if Input.is_action_pressed("run") else walk_speed

    if direction:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
    else:
        velocity.x = move_toward(velocity.x, 0, speed)
        velocity.z = move_toward(velocity.z, 0, speed)

    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_velocity

    move_and_slide()

func _unhandled_input(event):
    if event is InputEventMouseMotion:
        rotate_y(-event.relative.x * mouse_sensitivity)
        camera_pitch -= event.relative.y * mouse_sensitivity
        camera_pitch = clamp(camera_pitch, -0.8, 0.5)
        camera_arm.rotation.x = camera_pitch
