class_name SlideStats
extends Resource
## Slide and slide-hop tuning (GDD 5.1 and 6).
## Data file: res://resources/abilities/slide.tres

## Speed a slide starts at (m/s).
@export var start_speed := 13.0
## Seconds for a slide on flat ground to slow from start speed to run speed.
@export var duration := 1.0
## A slide needs at least this speed to start (m/s): sprint speed, roughly.
@export var min_start_speed := 8.5
## The slide ends below this speed (m/s).
@export var end_speed := 7.0
## Seconds before another slide can give the start-speed boost, so chaining
## slide-hops can't keep the cook at full slide speed forever.
@export var boost_cooldown := 1.5
## How strongly slopes speed up or slow down a slide (1 = full gravity along the slope).
@export var slope_acceleration := 1.0
## How fast the cook can steer a slide (degrees per second).
@export var steer_speed := 60.0
## Collision height while sliding (m).
@export var capsule_height := 0.9
## Eye height while sliding (m).
@export var eye_height := 0.8
## Crawl speed when stuck low under a ceiling (m/s).
@export var crouch_speed := 3.0
