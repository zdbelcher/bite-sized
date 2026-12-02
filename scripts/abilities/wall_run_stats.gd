class_name WallRunStats
extends Resource
## Wall-run tuning (GDD 5.1 and 6). Wall-runs start automatically when jumping
## along a wall at speed while holding forward.
## Data file: res://resources/abilities/wall_run.tres

## Speed along the wall (m/s). Faster entries keep their speed.
@export var speed := 11.0
## Longest wall-run on one wall (s).
@export var max_time := 1.8
## Horizontal speed needed to start a wall-run (m/s).
@export var min_entry_speed := 6.0
## Downward drift reached at the end of a wall-run (m/s). It starts at zero.
@export var max_drift_speed := 2.0
## How quickly upward or downward speed settles into the drift (m/s²).
@export var vertical_damping := 20.0
## Small push into the wall that keeps the cook on it (m/s).
@export var stick_speed := 1.0
## How far beside the cook a wall is detected (m, past the collision capsule).
@export var detect_distance := 0.5
## Push away from the wall when jumping off it (m/s).
@export var jump_push := 6.0
## Camera roll away from the wall (degrees). Can be turned off in comfort settings.
@export var camera_tilt := 8.0
