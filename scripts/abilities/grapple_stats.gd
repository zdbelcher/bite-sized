class_name GrappleStats
extends Resource
## Grappling hook tuning (GDD 5.1 and 6). No cooldown and no ammo.
## Data file: res://resources/abilities/grapple.tres

## Longest hook shot (m). Reaches a giant's tabletop (11 m up) from across a room.
@export var max_range := 35.0
## Top reel-in speed toward the hook (m/s).
@export var reel_speed := 20.0
## How hard the rope pulls toward the hook (m/s²). Above gravity so it lifts the cook.
@export var pull_acceleration := 45.0
## The hook lets go when the cook gets this close to it (m).
@export var detach_distance := 1.5
## Speed a hooked light ingredient flies back toward the cook (m/s).
@export var yank_speed := 15.0
