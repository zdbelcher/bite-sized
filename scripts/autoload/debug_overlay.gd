extends CanvasLayer
## On-screen performance stats for spotting slowdowns as they happen.
##
## Toggle with the "toggle_debug_overlay" input action (F3, or View/Back on a gamepad).
## Only runs in debug builds: exported release builds remove it at startup.
##
## Each line is colored against the performance budget in docs/CONVENTIONS.md:
## green = under 80% of budget, yellow = 80-100%, red = over budget.

const UPDATE_INTERVAL_SEC: float = 0.25
const BYTES_PER_MB: float = 1024.0 * 1024.0

# Performance budget (Steam Deck, 1280x800). Keep in sync with docs/CONVENTIONS.md.
const TARGET_FPS: float = 60.0
const FRAME_BUDGET_MS: float = 1000.0 / TARGET_FPS
const WORST_FRAME_BUDGET_MS: float = 33.0
# With vsync on, frames last exactly one screen refresh (16.67 ms at 60 Hz),
# a hair over the budget. This tolerance stops a steady 60 FPS showing as over.
const FRAME_TOLERANCE_MS: float = 0.5
const PHYSICS_BUDGET_MS: float = 3.0
const RAM_BUDGET_MB: float = 4096.0
const VRAM_BUDGET_MB: float = 3072.0
const DRAW_CALL_BUDGET: float = 1500.0
const PRIMITIVE_BUDGET: float = 1_000_000.0
const NODE_BUDGET: float = 10_000.0

const WARN_RATIO: float = 0.8
const COLOR_OK: String = "#99ff99"
const COLOR_WARN: String = "#ffd966"
const COLOR_OVER: String = "#ff7373"
const COLOR_INFO: String = "#dddddd"

var _text: RichTextLabel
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

	_text = RichTextLabel.new()
	_text.bbcode_enabled = true
	_text.fit_content = true
	_text.autowrap_mode = TextServer.AUTOWRAP_OFF
	_text.scroll_active = false
	_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	# Large enough to read on the Steam Deck's 7-inch screen.
	_text.add_theme_font_size_override("normal_font_size", 22)
	_text.add_theme_constant_override("outline_size", 4)
	_text.add_theme_color_override("font_outline_color", Color.BLACK)
	panel.add_child(_text)


func _refresh_text() -> void:
	var avg_ms: float = _frame_ms_sum / maxi(_frame_count, 1)
	var fps: float = Performance.get_monitor(Performance.TIME_FPS)
	# TIME_PROCESS covers the whole frame including the wait for vsync,
	# so it is shown for information only. Measure script cost in Debugger > Profiler.
	var process_ms: float = Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0
	var physics_ms: float = Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0
	var ram_mb: float = Performance.get_monitor(Performance.MEMORY_STATIC) / BYTES_PER_MB
	var vram_mb: float = Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / BYTES_PER_MB
	var draw_calls: float = Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)
	var objects: float = Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)
	var primitives: float = Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME)
	var nodes: float = Performance.get_monitor(Performance.OBJECT_NODE_COUNT)
	var window: Vector2i = get_viewport().get_window().size

	var frame_color: String = _frame_color(avg_ms, _frame_ms_worst)

	var lines: PackedStringArray = [
		_line(frame_color,
			"FPS: %d   (target %d)" % [roundi(fps), int(TARGET_FPS)]),
		_line(frame_color,
			"Frame: %.1f ms avg / %.1f worst   (budget %.1f / %.0f)"
			% [avg_ms, _frame_ms_worst, FRAME_BUDGET_MS, WORST_FRAME_BUDGET_MS]),
		_line(COLOR_INFO,
			"Process (whole frame): %.1f ms" % process_ms),
		_line(_budget_color(physics_ms, PHYSICS_BUDGET_MS),
			"Physics: %.1f / %.0f ms" % [physics_ms, PHYSICS_BUDGET_MS]),
		_line(_budget_color(ram_mb, RAM_BUDGET_MB),
			"RAM (Godot): %.0f / %.0f MB" % [ram_mb, RAM_BUDGET_MB]),
		_line(_budget_color(vram_mb, VRAM_BUDGET_MB),
			"VRAM: %.0f / %.0f MB" % [vram_mb, VRAM_BUDGET_MB]),
		_line(_budget_color(draw_calls, DRAW_CALL_BUDGET),
			"Draw calls: %d / %d" % [int(draw_calls), int(DRAW_CALL_BUDGET)]),
		_line(_budget_color(primitives, PRIMITIVE_BUDGET),
			"Primitives: %s / %s" % [_format_count(primitives), _format_count(PRIMITIVE_BUDGET)]),
		_line(_budget_color(nodes, NODE_BUDGET),
			"Nodes: %s / %s" % [_format_count(nodes), _format_count(NODE_BUDGET)]),
		_line(COLOR_INFO,
			"Objects: %d   Window: %d x %d" % [int(objects), window.x, window.y]),
	]
	_text.text = "\n".join(lines)


func _budget_color(value: float, budget: float) -> String:
	if value > budget:
		return COLOR_OVER
	if value > budget * WARN_RATIO:
		return COLOR_WARN
	return COLOR_OK


## Red if the average misses the frame budget or any frame is a hitch,
## yellow if only some frames went over, green otherwise.
func _frame_color(avg_ms: float, worst_ms: float) -> String:
	var limit_ms: float = FRAME_BUDGET_MS + FRAME_TOLERANCE_MS
	if avg_ms > limit_ms or worst_ms > WORST_FRAME_BUDGET_MS:
		return COLOR_OVER
	if worst_ms > limit_ms:
		return COLOR_WARN
	return COLOR_OK


func _line(color: String, content: String) -> String:
	return "[color=%s]%s[/color]" % [color, content]


func _reset_samples() -> void:
	_elapsed_sec = 0.0
	_frame_ms_sum = 0.0
	_frame_ms_worst = 0.0
	_frame_count = 0


func _format_count(value: float) -> String:
	if value >= 1_000_000.0:
		return "%.1fM" % (value / 1_000_000.0)
	if value >= 1_000.0:
		return "%.1fK" % (value / 1_000.0)
	return str(int(value))
