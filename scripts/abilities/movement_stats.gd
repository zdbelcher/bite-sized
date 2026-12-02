class_name MovementStats
extends Resource
## Ground, air and camera tuning for the cook (GDD 5.1 and 5.2).
## Data file: res://resources/abilities/movement.tres

@export_group("Ground")
## Default ground speed, empty-handed (m/s).
@export var run_speed := 7.0
## Sprint speed (m/s).
@export var sprint_speed := 10.0
## Seconds to reach full speed from a standstill.
@export var time_to_full_speed := 0.15
## Seconds to stop from sprint speed when the stick is let go.
@export var time_to_stop := 0.1
## Speed lost per second on the ground while above top speed (m/s²), so a
## slide-hop landing keeps its momentum for a moment instead of stopping dead.
@export var overspeed_friction := 10.0
## Sprint whenever moving, with no button needed (recommended on the Steam Deck).
@export var auto_sprint := false
## Sprint toggles on a press. When off, sprint is held.
@export var sprint_toggle := true

@export_group("Air")
## How quickly the cook can steer in the air (m/s²).
@export var air_acceleration := 20.0
## Air steering adds speed only up to this (m/s). Faster momentum is kept.
@export var air_max_speed := 7.0
## Gravity for the cook (m/s²). Higher than real gravity for snappier jumps.
@export var gravity := 25.0
@export var max_fall_speed := 50.0

@export_group("Camera")
## Eye height when standing (m).
@export var eye_height := 1.6
## Horizontal field of view (degrees). Settings slider: 70–120.
@export_range(70.0, 120.0) var fov := 90.0
## Extra field of view at high speed (degrees).
@export var speed_fov_boost := 8.0
## Head-bob height (m).
@export var head_bob_amount := 0.03
## Mouse look, in degrees per pixel of mouse motion.
@export var mouse_sensitivity := 0.08
## Gamepad look at full stick (degrees per second).
@export var gamepad_look_speed := 220.0
## Stick response curve: 1 is linear, higher gives finer aim near the centre.
@export var gamepad_response_curve := 2.0
@export var invert_y := false
