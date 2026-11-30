extends CanvasLayer
## On-screen performance stats for spotting slowdowns as they happen.
##
## Toggle with the "toggle_debug_overlay" input action (F3, or View/Back on a gamepad).
## Only runs in debug builds: exported release builds remove it at startup.

const UPDATE_INTERVAL_SEC: float = 0.25
const TARGET_FPS: float = 60.0
const FRAME_BUDGET_MS: float = 1000.0 / TARGET_FPS
const BYTES_PER_MB: float = 1024.0 * 1024.0

const COLOR_OK: Color = Color(0.6, 1.0, 0.6)
const COLOR_WARN: Color = Color(1.0, 0.85, 0.4)
const COLOR_OVER: Color = Color(1.0, 0.45, 0.45)

var _label: Label
var _last_ticks_usec: int = 0
var _elapsed_sec: float = 0.0
var _frame_ms_sum: float = 0.0
var _frame_ms_worst: float = 0.0
var _frame_count: int = 0


func _ready() -> void:
	if not OS.is_debug_build():
		queue_free()
		return

	layer = 128
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_build_ui()
	_last_ticks_usec = Time.get_ticks_usec()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_debug_overlay"):
		visible = not visible
		_reset_samples()
		get_viewport().set_input_as_handled()


func _process(_delta: float) -> void:
	# Real time is measured directly so the numbers stay correct
	# when the game is paused or Engine.time_scale is changed.
	var now_usec: int = Time.get_ticks_usec()
	var frame_ms: float = (now_usec - _last_ticks_usec) / 1000.0
	_last_ticks_usec = now_usec

	if not visible:
		return

	_frame_ms_sum += frame_ms
	_frame_ms_worst = maxf(_frame_ms_worst, frame_ms)
	_frame_count += 1
	_elapsed_sec += frame_ms / 1000.0

	if _elapsed_sec >= UPDATE_INTERVAL_SEC:
		_refresh_text()
		_reset_samples()


func _build_ui() -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.0, 0.0, 0.0, 0.65)
	style.set_corner_radius_all(4)
	style.set_content_margin_all(10.0)

	var panel := PanelContainer.new()
	panel.position = Vector2(12.0, 12.0)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)

	_label = Label.new()
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	# Large enough to read on the Steam Deck's 7-inch screen.
	_label.add_theme_font_size_override("font_size", 22)
	_label.add_theme_constant_override("outline_size", 4)
	_label.add_theme_color_override("font_outline_color", Color.BLACK)
	panel.add_child(_label)


func _refresh_text() -> void:
	var avg_ms: float = _frame_ms_sum / maxi(_frame_count, 1)
	var fps: float = Performance.get_monitor(Performance.TIME_FPS)
	var process_ms: float = Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	var physics_ms: float = Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0
	var ram_mb: float = Performance.get_monitor(Performance.MEMORY_STATIC) / BYTES_PER_MB
	var vram_mb: float = Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / BYTES_PER_MB
	var draw_calls: int = int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
	var objects: int = int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME))
	var primitives: int = int(Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
	var nodes: int = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	var screen: Vector2i = get_viewport().get_window().size

	var lines: PackedStringArray = [
		"FPS: %d   (target %d)" % [roundi(fps), int(TARGET_FPS)],
		"Frame: %.1f ms avg / %.1f ms worst   (budget %.1f ms)" % [avg_ms, _frame_ms_worst, FRAME_BUDGET_MS],
		"Script: %.1f ms   Physics: %.1f ms" % [process_ms, physics_ms],
		"RAM: %.0f MB   VRAM: %.0f MB" % [ram_mb, vram_mb],
		"Draw calls: %d   Objects: %d" % [draw_calls, objects],
		"Primitives: %s   Nodes: %d" % [_format_count(primitives), nodes],
		"Window: %d x %d" % [screen.x, screen.y],
	]
	_label.text = "\n".join(lines)

	if avg_ms > FRAME_BUDGET_MS:
		_label.add_theme_color_override("font_color", COLOR_OVER)
	elif _frame_ms_worst > FRAME_BUDGET_MS:
		_label.add_theme_color_override("font_color", COLOR_WARN)
	else:
		_label.add_theme_color_override("font_color", COLOR_OK)


func _reset_samples() -> void:
	_elapsed_sec = 0.0
	_frame_ms_sum = 0.0
	_frame_ms_worst = 0.0
	_frame_count = 0


func _format_count(value: int) -> String:
	if value >= 1_000_000:
		return "%.1fM" % (value / 1_000_000.0)
	if value >= 1_000:
		return "%.1fK" % (value / 1_000.0)
	return str(value)
