class_name JumpStats
extends Resource
## Jump and double jump tuning (GDD 5.1 and 6).
## Data file: res://resources/abilities/jump.tres

## Jump height (m). Clears a fallen tomato (1.2 m).
@export var height := 1.5
## Extra height from the double jump (m).
@export var double_jump_height := 1.2
## A jump still works this long after running off a ledge (s).
@export var coyote_time := 0.1
## A jump pressed this long before landing still happens (s).
@export var jump_buffer := 0.1
