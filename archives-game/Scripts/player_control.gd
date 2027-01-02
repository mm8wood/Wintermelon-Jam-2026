extends CharacterBody3D

class_name Player

@export var speed  = 6.0
const FRICTION_MULT = .25
const JUMP_VELOCITY = 5
const TERMINAL_VELOCITY = 100
const LOW_MULT = 2.75

var gravity: float = 9.8

var mouse_sensitivity = .001

var is_rising: bool = false

# -90 to 90
var cam_lower_clamp: float = -75.0
var cam_upper_clamp: float = 75.0

@onready var pivot: Node3D = $Pivot
@onready var cam: Camera3D = $Pivot/Camera
@onready var cam_raycast: RayCast3D = $Pivot/Camera/CamRaycast

@export var fade_in_duration: float = .5
@export var start_rotation: Vector3
@export var hide_mouse: bool = true
@export var can_jump: bool = true
#@export var dynamic_spawn: bool = true
#@export var respawn_check_time: float = 2.0

var is_jumping: bool = false
var time_elapsed: float = 0.0
var current_rayinteractable: RaycastInteractable

@onready var is_mouse_showing: bool = !hide_mouse
@onready var spawnpoint: Vector3 = self.position


func _ready() -> void:
	GlobalNodes.player = self
	print(GlobalNodes.player.name)
	if (hide_mouse):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	rotation = Vector3.ZERO
	
	#MainUINode.fade_black(true, fade_in_duration)

func _process(_delta: float) -> void:
	#time_elapsed += delta
	cam.fov = GlobalNodes.fov_slider
	mouse_sensitivity = .9 * remap(GlobalNodes.sensitivity_slider,GlobalNodes.sens_min,GlobalNodes.sens_max,.001,.01)
	move_and_slide()
	#if (dynamic_spawn):
		#if (time_elapsed >= respawn_check_time):
			#time_elapsed -= respawn_check_time
			#if is_on_floor():
				#spawnpoint = self.position


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if is_mouse_showing:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			is_mouse_showing = false
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			is_mouse_showing = true
	if event.is_action_pressed("interact"):
		interact_raycast()
	if (event is InputEventMouseMotion):
		pivot.rotate_y(-event.relative.x * mouse_sensitivity)
		cam.rotate_x(-event.relative.y * mouse_sensitivity)
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(cam_lower_clamp),deg_to_rad(cam_upper_clamp))
	
func _physics_process(delta: float) -> void:
	# add gravity
	if velocity.y > -TERMINAL_VELOCITY:
		velocity.y -= gravity * delta
		# normal jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# do low jump
	if (!Input.is_action_pressed("jump") and velocity.y > 0):
		velocity.y -= gravity * LOW_MULT * delta
		
	# get input vector and compute direction in reference to cam pivot
	var input := Input.get_vector("left", "right", "forward", "backward")
	var direction := (pivot.transform.basis * Vector3(input.x, 0, input.y)).normalized()
	
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed * FRICTION_MULT)
		velocity.z = move_toward(velocity.z, 0, speed * FRICTION_MULT)

func interact_raycast() -> void:
	if (cam_raycast.is_colliding()):
		var collider := cam_raycast.get_collider()
		if (collider.has_method("RaycastInteract")):
			collider.RaycastInteract()
