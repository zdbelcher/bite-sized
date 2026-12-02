class_name Player
extends CharacterBody3D
## The Cook: first-person movement for the movement prototype (GDD 5.1, 5.2 and 6).
##
## Every physics tick reads the controls into a [Player.FrameInput], and
## [method simulate] moves the cook from that input alone. The co-op netcode
## prototype can feed it a remote player's input the same way.

signal state_changed(new_state: State)

enum State { GROUND, AIR, SLIDE, WALL_RUN, GRAPPLE }

## Physics layer bits (Project Settings > Layer Names > 3D Physics).
const LAYER_WORLD := 1
const LAYER_FOOD := 1 << 2
const LAYER_CONTRAPTION := 1 << 3
const LAYER_GIANT := 1 << 4
const WALL_RUN_MASK := LAYER_WORLD | LAYER_FOOD | LAYER_CONTRAPTION
const GRAPPLE_MASK := LAYER_WORLD | LAYER_FOOD | LAYER_CONTRAPTION | LAYER_GIANT
## Rigid bodies in this group fly to the cook when hooked, instead of pulling the cook.
const LIGHT_FOOD_GROUP := &"light_food"
const STAND_HEIGHT := 1.75
const CHEST_HEIGHT := 1.2
## Falling below this height puts the cook back at the spawn point.
const FALL_RESET_Y := -30.0

## One physics tick of player input.
class FrameInput:
	## Stick or WASD: x is right, y is back (the order Input.get_vector uses).
	var move := Vector2.ZERO
	## Facing, in radians around the up axis.
	var yaw := 0.0
	var aim_origin := Vector3.ZERO
	var aim_direction := Vector3.FORWARD
	var jump_pressed := false
	var sprint_pressed := false
	var sprint_held := false
	var slide_pressed := false
	var slide_held := false
	var grapple_pressed := false
	var grapple_held := false

@export var movement_stats: MovementStats
@export var slide_stats: SlideStats
@export var jump_stats: JumpStats
@export var wall_run_stats: WallRunStats
@export var grapple_stats: GrappleStats

@export_group("Comfort")
## These move to the settings menu later (board task: first-person comfort options).
@export var head_bob := true
@export var wall_run_tilt := true
@export var landing_dip := true
@export var speed_fov := true

var state: State = State.AIR

var _yaw := 0.0
var _pitch := 0.0
var _sprinting := false
var _crouched := false
var _double_jump_ready := true
var _coyote_timer := 0.0
var _jump_buffer_timer := 0.0
var _slide_boost_cooldown := 0.0
var _wall_normal := Vector3.ZERO
var _last_wall_normal := Vector3.ZERO
var _wall_timer := 0.0
var _grapple_point := Vector3.ZERO
var _rope_length := 0.0
var _spawn_position := Vector3.ZERO
var _spawn_yaw := 0.0
var _eye_height := 1.6
var _camera_roll := 0.0
var _dip := 0.0
var _bob_time := 0.0
var _fov_boost := 0.0

@onready var _shape: CollisionShape3D = $CollisionShape3D
@onready var _capsule: CapsuleShape3D = _shape.shape as CapsuleShape3D
@onready var _camera_rig: Node3D = $CameraRig
@onready var _camera: Camera3D = $CameraRig/Camera3D
@onready var _hook: Node3D = $CameraRig/Camera3D/Hook
@onready var _rope: MeshInstance3D = $Rope
@onready var _crosshair: ColorRect = $DebugHud/Crosshair
@onready var _stats_label: Label = $DebugHud/Stats


func _ready() -> void:
	# The body never turns: facing lives in _yaw, which the camera and input use.
	_spawn_position = global_position
	_spawn_yaw = global_rotation.y
	_yaw = _spawn_yaw
	global_rotation = Vector3.ZERO
	# Each cook resizes its own capsule when sliding, so it can't share the scene's.
	_capsule = _capsule.duplicate() as CapsuleShape3D
	_shape.shape = _capsule
	# The camera and rope follow the interpolated body in _process (see CONVENTIONS.md).
	_camera_rig.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	_rope.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	_eye_height = movement_stats.eye_height
	_camera.keep_aspect = Camera3D.KEEP_WIDTH
	_camera.fov = movement_stats.fov
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"pause"):
		var captured := Input.mouse_mode == Input.MOUSE_MODE_CAPTURED
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if captured else Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion := event as InputEventMouseMotion
		var sensitivity := deg_to_rad(movement_stats.mouse_sensitivity)
		_turn(-motion.screen_relative.x * sensitivity, -motion.screen_relative.y * sensitivity)


func _process(delta: float) -> void:
	_gamepad_look(delta)
	_update_camera(delta)
	_update_rope()
	_update_hud()


func _physics_process(delta: float) -> void:
	simulate(_read_input(), delta)
	if global_position.y < FALL_RESET_Y:
		respawn()


## Moves the cook one physics tick from [param input].
func simulate(input: FrameInput, delta: float) -> void:
	var wish := Basis(Vector3.UP, input.yaw) * Vector3(input.move.x, 0.0, input.move.y)
	_update_sprint(input)
	_update_timers(input, delta)

	if input.grapple_pressed:
		_try_fire_grapple(input)
	elif state == State.GRAPPLE and not input.grapple_held:
		_set_state(State.AIR)

	match state:
		State.GROUND:
			_ground_move(wish, input, delta)
		State.SLIDE:
			_slide_move(wish, input, delta)
		State.AIR:
			_air_move(wish, input, delta)
		State.WALL_RUN:
			_wall_run_move(wish, input, delta)
		State.GRAPPLE:
			_grapple_move(wish, delta)

	var fall_speed := -velocity.y
	move_and_slide()
	_after_move(input, fall_speed)


## Puts the cook back at the spawn point.
func respawn() -> void:
	global_position = _spawn_position
	velocity = Vector3.ZERO
	_yaw = _spawn_yaw
	_pitch = 0.0
	_set_crouched(false)
	_set_state(State.AIR)
	reset_physics_interpolation()


# --- Input -------------------------------------------------------------------

func _read_input() -> FrameInput:
	var input := FrameInput.new()
	input.move = Input.get_vector(&"move_left", &"move_right", &"move_forward", &"move_back")
	input.yaw = _yaw
	input.aim_origin = _camera.global_position
	input.aim_direction = -_camera.global_basis.z
	input.jump_pressed = Input.is_action_just_pressed(&"jump")
	input.sprint_pressed = Input.is_action_just_pressed(&"sprint")
	input.sprint_held = Input.is_action_pressed(&"sprint")
	input.slide_pressed = Input.is_action_just_pressed(&"slide")
	input.slide_held = Input.is_action_pressed(&"slide")
	input.grapple_pressed = Input.is_action_just_pressed(&"grapple")
	input.grapple_held = Input.is_action_pressed(&"grapple")
	return input


func _gamepad_look(delta: float) -> void:
	var stick := Input.get_vector(&"look_left", &"look_right", &"look_up", &"look_down")
	if stick.is_zero_approx():
		return
	stick *= pow(stick.length(), movement_stats.gamepad_response_curve - 1.0)
	var speed := deg_to_rad(movement_stats.gamepad_look_speed) * delta
	_turn(-stick.x * speed, -stick.y * speed)


func _turn(yaw_delta: float, pitch_delta: float) -> void:
	if movement_stats.invert_y:
		pitch_delta = -pitch_delta
	_yaw = wrapf(_yaw + yaw_delta, -PI, PI)
	_pitch = clampf(_pitch + pitch_delta, deg_to_rad(-89.0), deg_to_rad(89.0))


func _update_sprint(input: FrameInput) -> void:
	var moving := input.move.length() > 0.2 and input.move.y < 0.1
	if movement_stats.auto_sprint:
		_sprinting = moving
	elif movement_stats.sprint_toggle:
		if input.sprint_pressed:
			_sprinting = not _sprinting
		if state == State.GROUND and not moving:
			_sprinting = false
	else:
		_sprinting = input.sprint_held and moving


func _update_timers(input: FrameInput, delta: float) -> void:
	_coyote_timer = maxf(_coyote_timer - delta, 0.0)
	_slide_boost_cooldown = maxf(_slide_boost_cooldown - delta, 0.0)
	if input.jump_pressed:
		_jump_buffer_timer = jump_stats.jump_buffer
	else:
		_jump_buffer_timer = maxf(_jump_buffer_timer - delta, 0.0)


# --- States ------------------------------------------------------------------

func _ground_move(wish: Vector3, input: FrameInput, delta: float) -> void:
	if _jump_buffer_timer > 0.0:
		_jump()
		return
	if input.slide_pressed and _horizontal_speed() >= slide_stats.min_start_speed:
		_start_slide()
		_slide_move(wish, input, delta)
		return

	var top_speed := movement_stats.sprint_speed if _sprinting else movement_stats.run_speed
	var target := wish * top_speed
	var h := _horizontal_velocity()
	var rate: float
	if wish.is_zero_approx():
		rate = movement_stats.sprint_speed / movement_stats.time_to_stop
	elif h.length() > top_speed and h.normalized().dot(wish.normalized()) > 0.5:
		rate = movement_stats.overspeed_friction
	else:
		rate = top_speed / movement_stats.time_to_full_speed
	_set_horizontal_velocity(h.move_toward(target, rate * delta))
	_apply_gravity(delta)


func _start_slide() -> void:
	_set_state(State.SLIDE)
	_set_crouched(true)
	var h := _horizontal_velocity()
	if _slide_boost_cooldown <= 0.0 and h.length() < slide_stats.start_speed and not h.is_zero_approx():
		_set_horizontal_velocity(h.normalized() * slide_stats.start_speed)
		_slide_boost_cooldown = slide_stats.boost_cooldown


func _slide_move(wish: Vector3, input: FrameInput, delta: float) -> void:
	if _jump_buffer_timer > 0.0 and _can_stand():
		# Slide-hop: the jump keeps the slide's speed.
		_set_crouched(false)
		_jump()
		return

	var h := _horizontal_velocity()
	# A slope's floor normal leans downhill, so this speeds up downhill and slows uphill.
	var floor_normal := get_floor_normal()
	h += Vector3(floor_normal.x, 0.0, floor_normal.z) * movement_stats.gravity * slide_stats.slope_acceleration * delta
	var friction := (slide_stats.start_speed - movement_stats.run_speed) / slide_stats.duration
	h = h.move_toward(Vector3.ZERO, friction * delta)
	if not wish.is_zero_approx() and not h.is_zero_approx():
		var max_turn := deg_to_rad(slide_stats.steer_speed) * delta
		h = h.rotated(Vector3.UP, clampf(h.signed_angle_to(wish, Vector3.UP), -max_turn, max_turn))

	var can_stand := _can_stand()
	if not can_stand and h.length() < slide_stats.crouch_speed:
		h = wish * slide_stats.crouch_speed  # Stuck under something low: crawl.
	_set_horizontal_velocity(h)
	_apply_gravity(delta)

	if can_stand and (not input.slide_held or h.length() < slide_stats.end_speed):
		_set_crouched(false)
		_set_state(State.GROUND)


func _air_move(wish: Vector3, input: FrameInput, delta: float) -> void:
	if _jump_buffer_timer > 0.0:
		if _coyote_timer > 0.0:
			_jump()
		elif _double_jump_ready:
			_double_jump(wish)
	elif _try_start_wall_run(input):
		_wall_run_move(wish, input, delta)
		return
	_air_accelerate(wish, delta)
	_apply_gravity(delta)


func _jump() -> void:
	velocity.y = _jump_speed(jump_stats.height)
	_jump_buffer_timer = 0.0
	_coyote_timer = 0.0
	_set_state(State.AIR)


func _double_jump(wish: Vector3) -> void:
	_double_jump_ready = false
	_jump_buffer_timer = 0.0
	if not wish.is_zero_approx():
		# The double jump can change direction, keeping the current speed.
		var speed := maxf(_horizontal_speed(), movement_stats.run_speed * wish.length())
		_set_horizontal_velocity(wish.normalized() * speed)
	velocity.y = _jump_speed(jump_stats.double_jump_height)


func _try_start_wall_run(input: FrameInput) -> bool:
	if input.move.y > -0.3:
		return false  # Wall-runs need forward held.
	var h := _horizontal_velocity()
	if h.length() < wall_run_stats.min_entry_speed:
		return false
	var direction := h.normalized()
	var normal := _find_wall_beside(direction)
	if normal.is_zero_approx():
		return false
	if normal.dot(_last_wall_normal) > 0.95:
		return false  # Same wall again before landing.
	if absf(direction.dot(normal)) > 0.7:
		return false  # Running into the wall, not along it.
	_wall_normal = normal
	_last_wall_normal = normal
	_wall_timer = 0.0
	_double_jump_ready = true
	_set_state(State.WALL_RUN)
	return true


func _wall_run_move(wish: Vector3, input: FrameInput, delta: float) -> void:
	_wall_timer += delta
	if _jump_buffer_timer > 0.0:
		_wall_jump()
		return
	var normal := _wall_ray(-_wall_normal)
	if normal.is_zero_approx() or _wall_timer >= wall_run_stats.max_time or input.move.y > -0.3:
		_set_state(State.AIR)
		_air_accelerate(wish, delta)
		_apply_gravity(delta)
		return

	_wall_normal = normal  # Follows curved walls.
	var h := _horizontal_velocity()
	var along := h - normal * h.dot(normal)
	if along.length() < 0.1:
		_set_state(State.AIR)
		return
	along = along.normalized()
	var speed := maxf(h.dot(along), wall_run_stats.speed)
	_set_horizontal_velocity(along * speed - normal * wall_run_stats.stick_speed)
	var drift := -wall_run_stats.max_drift_speed * (_wall_timer / wall_run_stats.max_time)
	velocity.y = move_toward(velocity.y, drift, wall_run_stats.vertical_damping * delta)


func _wall_jump() -> void:
	var h := _horizontal_velocity()
	h -= _wall_normal * minf(h.dot(_wall_normal), 0.0)  # Drop the push into the wall.
	_set_horizontal_velocity(h + _wall_normal * wall_run_stats.jump_push)
	velocity.y = _jump_speed(jump_stats.height)
	_jump_buffer_timer = 0.0
	_double_jump_ready = true
	_set_state(State.AIR)


func _try_fire_grapple(input: FrameInput) -> void:
	var hit := _aim_ray(input.aim_origin, input.aim_direction)
	if hit.is_empty():
		return
	var collider: Object = hit["collider"]
	if collider is RigidBody3D and (collider as Node).is_in_group(LIGHT_FOOD_GROUP):
		_yank(collider as RigidBody3D)
		return
	if _crouched and not _can_stand():
		return
	_set_crouched(false)
	_grapple_point = hit["position"]
	_rope_length = _grapple_point.distance_to(_chest())
	_double_jump_ready = true
	_set_state(State.GRAPPLE)


func _grapple_move(wish: Vector3, delta: float) -> void:
	var to_point := _grapple_point - _chest()
	var distance := to_point.length()
	if distance <= grapple_stats.detach_distance:
		_set_state(State.AIR)
		_apply_gravity(delta)
		return
	var direction := to_point / distance
	var toward := velocity.dot(direction)
	if toward < grapple_stats.reel_speed:
		velocity += direction * minf(grapple_stats.pull_acceleration * delta, grapple_stats.reel_speed - toward)
	_apply_gravity(delta)
	_air_accelerate(wish, delta)
	# The rope only shortens: moving away from the hook at full length is cancelled.
	_rope_length = minf(_rope_length, distance)
	if distance >= _rope_length and velocity.dot(direction) < 0.0:
		velocity -= direction * velocity.dot(direction)


## Throws a hooked light ingredient toward the cook's hands.
func _yank(body: RigidBody3D) -> void:
	var to_cook := _chest() - body.global_position
	var flight_time := maxf(to_cook.length() / grapple_stats.yank_speed, 0.1)
	var gravity := float(ProjectSettings.get_setting("physics/3d/default_gravity")) * body.gravity_scale
	body.sleeping = false
	body.linear_velocity = to_cook / flight_time + Vector3.UP * 0.5 * gravity * flight_time


func _after_move(input: FrameInput, fall_speed: float) -> void:
	var on_floor := is_on_floor()
	match state:
		State.GROUND:
			if not on_floor:
				_coyote_timer = jump_stats.coyote_time
				_set_state(State.AIR)
		State.SLIDE:
			if not on_floor:
				if _can_stand():
					_set_crouched(false)
				_coyote_timer = jump_stats.coyote_time
				_set_state(State.AIR)
		State.AIR, State.WALL_RUN:
			if on_floor and velocity.y <= 0.0:
				_land(input, fall_speed)


func _land(input: FrameInput, fall_speed: float) -> void:
	_double_jump_ready = true
	_last_wall_normal = Vector3.ZERO
	_dip = clampf(fall_speed * 0.012, 0.0, 0.2)
	if _crouched or (input.slide_held and _horizontal_speed() >= slide_stats.min_start_speed):
		_start_slide()
	else:
		_set_state(State.GROUND)


func _set_state(new_state: State) -> void:
	if new_state == state:
		return
	state = new_state
	state_changed.emit(new_state)


# --- Helpers -----------------------------------------------------------------

func _air_accelerate(wish: Vector3, delta: float) -> void:
	if wish.is_zero_approx():
		return
	# Steering only adds speed up to air_max_speed, so faster momentum is kept.
	var direction := wish.normalized()
	var max_speed := movement_stats.air_max_speed * wish.length()
	var current := _horizontal_velocity().dot(direction)
	velocity += direction * clampf(max_speed - current, 0.0, movement_stats.air_acceleration * delta)


func _apply_gravity(delta: float) -> void:
	velocity.y = maxf(velocity.y - movement_stats.gravity * delta, -movement_stats.max_fall_speed)


func _jump_speed(height: float) -> float:
	return sqrt(2.0 * movement_stats.gravity * height)


func _horizontal_velocity() -> Vector3:
	return Vector3(velocity.x, 0.0, velocity.z)


func _set_horizontal_velocity(h: Vector3) -> void:
	velocity.x = h.x
	velocity.z = h.z


func _horizontal_speed() -> float:
	return _horizontal_velocity().length()


func _chest() -> Vector3:
	return global_position + Vector3.UP * CHEST_HEIGHT


func _set_crouched(crouched: bool) -> void:
	if crouched == _crouched:
		return
	_crouched = crouched
	_capsule.height = slide_stats.capsule_height if crouched else STAND_HEIGHT
	_shape.position.y = _capsule.height * 0.5


func _can_stand() -> bool:
	if not _crouched:
		return true
	return not test_move(global_transform, Vector3.UP * (STAND_HEIGHT - _capsule.height))


## Returns the horizontal normal of a wall to the left or right of [param direction], or zero.
func _find_wall_beside(direction: Vector3) -> Vector3:
	var side := direction.cross(Vector3.UP)
	for check: Vector3 in [side, -side]:
		var normal := _wall_ray(check)
		if not normal.is_zero_approx():
			return normal
	return Vector3.ZERO


func _wall_ray(direction: Vector3) -> Vector3:
	var from := global_position + Vector3.UP * (STAND_HEIGHT * 0.5)
	var to := from + direction * (_capsule.radius + wall_run_stats.detect_distance)
	var query := PhysicsRayQueryParameters3D.create(from, to, WALL_RUN_MASK, [get_rid()])
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return Vector3.ZERO
	var normal: Vector3 = hit["normal"]
	if absf(normal.y) > 0.3:
		return Vector3.ZERO  # Too sloped to run on.
	return Vector3(normal.x, 0.0, normal.z).normalized()


func _aim_ray(origin: Vector3, direction: Vector3) -> Dictionary:
	var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * grapple_stats.max_range, GRAPPLE_MASK, [get_rid()])
	return get_world_3d().direct_space_state.intersect_ray(query)


# --- Presentation ------------------------------------------------------------

func _update_camera(delta: float) -> void:
	var target_eye := slide_stats.eye_height if _crouched else movement_stats.eye_height
	_eye_height = lerpf(_eye_height, target_eye, 1.0 - exp(-15.0 * delta))
	_dip = lerpf(_dip, 0.0, 1.0 - exp(-8.0 * delta))

	var h_speed := _horizontal_speed()
	var bob := 0.0
	if head_bob and state == State.GROUND and h_speed > 1.0:
		_bob_time += delta * h_speed / 2.8 * TAU  # About one bob cycle per two 1.4 m steps.
		bob = sin(_bob_time) * movement_stats.head_bob_amount

	var roll_target := 0.0
	if wall_run_tilt and state == State.WALL_RUN:
		var right := Basis(Vector3.UP, _yaw) * Vector3.RIGHT
		roll_target = -deg_to_rad(wall_run_stats.camera_tilt) * signf(_wall_normal.dot(right))
	_camera_roll = lerpf(_camera_roll, roll_target, 1.0 - exp(-10.0 * delta))

	var boost := 0.0
	if speed_fov:
		var fast := slide_stats.start_speed + 5.0
		boost = movement_stats.speed_fov_boost * clampf((velocity.length() - movement_stats.sprint_speed) / (fast - movement_stats.sprint_speed), 0.0, 1.0)
	_fov_boost = lerpf(_fov_boost, boost, 1.0 - exp(-6.0 * delta))
	_camera.fov = movement_stats.fov + _fov_boost

	var dip := _dip if landing_dip else 0.0
	var origin := get_global_transform_interpolated().origin + Vector3.UP * (_eye_height - dip + bob)
	_camera_rig.global_transform = Transform3D(Basis(Vector3.UP, _yaw), origin)
	_camera.rotation = Vector3(_pitch, 0.0, _camera_roll)


func _update_rope() -> void:
	_rope.visible = state == State.GRAPPLE
	if not _rope.visible:
		return
	var from := _hook.global_position
	var offset := _grapple_point - from
	var length := offset.length()
	if length < 0.01:
		return
	var up := Vector3.UP if absf(offset.normalized().y) < 0.99 else Vector3.FORWARD
	var rope_basis := Basis.looking_at(offset, up) * Basis.from_scale(Vector3(1.0, 1.0, length))
	_rope.global_transform = Transform3D(rope_basis, from + offset * 0.5)


func _update_hud() -> void:
	var in_range := not _aim_ray(_camera.global_position, -_camera.global_basis.z).is_empty()
	_crosshair.color = Color(1.0, 0.85, 0.4) if in_range else Color(1.0, 1.0, 1.0, 0.4)
	_stats_label.text = "%s   %.1f m/s   vertical %.1f\nSprint %s   Double jump %s" % [
		State.find_key(state), _horizontal_speed(), velocity.y,
		"on" if _sprinting else "off", "ready" if _double_jump_ready else "used",
	]
