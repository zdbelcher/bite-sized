# PLACEHOLDER ART GENERATOR. Everything under res://assets/placeholder/ is temporary
# and must be replaced before release (see the "placeholder-art" issues on GitHub).
#
# Writes the placeholder SVGs, then rasterizes the app icon (PNG + Windows ICO) and the
# boot splash (PNG). Rerun after editing a design:
#   Godot_v4.7-stable_win64_console.exe --headless --path . -s res://assets/placeholder/generate_placeholder_art.gd
extends SceneTree

const DIR := "res://assets/placeholder/"

# Storybook palette from GDD section 13: cool stone against warm firelight, gold for the Goose.
const STONE_DARK := "#1b2230"
const STONE := "#33435a"
const STONE_LIGHT := "#4d6380"
const AMBER := "#f2a03d"
const ORANGE := "#e2672b"
const GOLD := "#f5c542"
const GOLD_DARK := "#a8771f"
const CREAM := "#f6e7c8"
const BREAD := "#d8964a"
const CRUST := "#8f4f1f"
const HAZARD := "#ff5a2a"
const INK := "#141821"

# A tiny stroke font on a 4×6 grid (y down), so text renders without font files.
const GLYPHS := {
	"A": [[[0, 6], [0, 2], [2, 0], [4, 2], [4, 6]], [[0, 4], [4, 4]]],
	"B": [[[0, 0], [0, 6]], [[0, 0], [3, 0], [4, 1], [4, 2], [3, 3], [0, 3]], [[3, 3], [4, 4], [4, 5], [3, 6], [0, 6]]],
	"C": [[[4, 1], [3, 0], [1, 0], [0, 1], [0, 5], [1, 6], [3, 6], [4, 5]]],
	"D": [[[0, 0], [0, 6], [2.5, 6], [4, 4.5], [4, 1.5], [2.5, 0], [0, 0]]],
	"E": [[[4, 0], [0, 0], [0, 6], [4, 6]], [[0, 3], [3, 3]]],
	"F": [[[4, 0], [0, 0], [0, 6]], [[0, 3], [3, 3]]],
	"G": [[[4, 1], [3, 0], [1, 0], [0, 1], [0, 5], [1, 6], [3, 6], [4, 5], [4, 3], [2, 3]]],
	"H": [[[0, 0], [0, 6]], [[4, 0], [4, 6]], [[0, 3], [4, 3]]],
	"I": [[[2, 0], [2, 6]], [[1, 0], [3, 0]], [[1, 6], [3, 6]]],
	"L": [[[0, 0], [0, 6], [4, 6]]],
	"M": [[[0, 6], [0, 0], [2, 3], [4, 0], [4, 6]]],
	"N": [[[0, 6], [0, 0], [4, 6], [4, 0]]],
	"O": [[[1, 0], [3, 0], [4, 1], [4, 5], [3, 6], [1, 6], [0, 5], [0, 1], [1, 0]]],
	"P": [[[0, 6], [0, 0], [3, 0], [4, 1], [4, 2], [3, 3], [0, 3]]],
	"R": [[[0, 6], [0, 0], [3, 0], [4, 1], [4, 2], [3, 3], [0, 3]], [[2, 3], [4, 6]]],
	"S": [[[4, 1], [3, 0], [1, 0], [0, 1], [0, 2], [1, 3], [3, 3], [4, 4], [4, 5], [3, 6], [1, 6], [0, 5]]],
	"T": [[[0, 0], [4, 0]], [[2, 0], [2, 6]]],
	"Z": [[[0, 0], [4, 0], [0, 6], [4, 6]]],
	"·": [[[2, 3], [2, 3]]],
}


func _init() -> void:
	var icon := _icon_svg()
	_write_text("icon/icon.svg", icon)
	_write_text("ui/title_logo.svg", _logo_svg())
	_write_text("ui/crosshair.svg", _crosshair_svg())
	_write_text("ui/crosshair_active.svg", _crosshair_active_svg())
	_write_text("ui/hud_grab.svg", _grab_svg())
	_write_text("ui/hud_pay_coin.svg", _coin_svg())
	_write_text("ui/hud_shift_clock.svg", _candle_svg())
	_write_text("ui/hud_greased.svg", _greased_svg())
	_write_text("ui/hud_chase_indicator.svg", _chase_svg())
	_write_text("ui/hud_ping.svg", _ping_svg())

	_render(icon, 256).save_png(DIR + "icon/icon.png")
	_write_ico("icon/icon.ico", icon, [16, 24, 32, 48, 64, 128, 256])
	DirAccess.make_dir_recursive_absolute(DIR + "splash")
	_render(_splash_svg(), 1920).save_png(DIR + "splash/boot_splash.png")
	print("Placeholder art written to ", DIR)
	quit()


# --- Designs -----------------------------------------------------------------

# A loaf with a giant bite out of it, and a tiny cook standing in the bite.
func _icon_svg() -> String:
	return _svg(256, 256, """
<defs>
  <radialGradient id="bg" cx="0.5" cy="0.38" r="0.75">
    <stop offset="0" stop-color="%s"/><stop offset="1" stop-color="%s"/>
  </radialGradient>
  <radialGradient id="loaf" cx="0.42" cy="0.38" r="0.7">
    <stop offset="0" stop-color="%s"/><stop offset="0.75" stop-color="%s"/><stop offset="1" stop-color="%s"/>
  </radialGradient>
  <mask id="bite">
    <rect width="256" height="256" fill="#fff"/>
    <circle cx="184" cy="72" r="44" fill="#000"/>
    <circle cx="218" cy="122" r="34" fill="#000"/>
    <circle cx="136" cy="40" r="30" fill="#000"/>
  </mask>
  <clipPath id="loaf_clip"><circle cx="122" cy="142" r="89"/></clipPath>
</defs>
<rect x="4" y="4" width="248" height="248" rx="44" fill="url(#bg)" stroke="%s" stroke-width="8"/>
<g mask="url(#bite)">
  <circle cx="122" cy="142" r="94" fill="url(#loaf)" stroke="%s" stroke-width="10"/>
  <path d="M70 120 Q96 104 122 120 M82 160 Q112 142 142 160 M100 198 Q124 184 150 198" fill="none" stroke="%s" stroke-width="9" stroke-linecap="round" opacity="0.8"/>
  <g clip-path="url(#loaf_clip)" fill="%s">
    <circle cx="184" cy="72" r="54"/><circle cx="218" cy="122" r="44"/><circle cx="136" cy="40" r="40"/>
  </g>
</g>
<g transform="translate(168 76)">
  <ellipse cx="0" cy="44" rx="16" ry="4" fill="%s" opacity="0.5"/>
  <path d="M-11 44 L-9 18 Q0 10 9 18 L11 44 Z" fill="%s" stroke="%s" stroke-width="3" stroke-linejoin="round"/>
  <circle cx="0" cy="8" r="8" fill="%s" stroke="%s" stroke-width="3"/>
  <path d="M-9 -2 Q-14 -14 -5 -14 Q0 -22 5 -14 Q14 -14 9 -2 Z" fill="#ffffff" stroke="%s" stroke-width="3" stroke-linejoin="round"/>
  <path d="M10 24 L22 12 M22 12 Q30 8 28 2" fill="none" stroke="%s" stroke-width="4" stroke-linecap="round"/>
</g>
""" % [STONE_LIGHT, STONE_DARK, "#f0b766", BREAD, CRUST, INK, CRUST, "#f5cf8e", "#fbe3b4", INK, CREAM, INK, "#f2c9a0", INK, INK, GOLD_DARK])


func _logo_svg() -> String:
	var body := """
<mask id="bite"><rect width="1024" height="384" fill="#fff"/><circle cx="1000" cy="30" r="70" fill="#000"/><circle cx="912" cy="8" r="44" fill="#000"/></mask>
<rect x="16" y="16" width="992" height="352" rx="40" fill="%s" stroke="%s" stroke-width="10" mask="url(#bite)"/>
""" % [STONE, GOLD_DARK]
	body += _text("BITE SIZED", 512, 200, 84, INK, 24, 7)
	body += _text("BITE SIZED", 512, 193, 84, AMBER, 14)
	body += _text("PLACEHOLDER LOGO", 512, 310, 36, CREAM, 6)
	return _svg(1024, 384, body)


func _splash_svg() -> String:
	var body := """
<defs><radialGradient id="glow" cx="0.5" cy="0.45" r="0.6">
  <stop offset="0" stop-color="%s"/><stop offset="1" stop-color="%s"/>
</radialGradient></defs>
<rect width="1920" height="1080" fill="url(#glow)"/>
<g transform="translate(832 110) scale(1)">%s</g>
""" % [STONE, STONE_DARK, _inner(_icon_svg())]
	body += _text("BITE SIZED", 960, 640, 150, INK, 32, 8)
	body += _text("BITE SIZED", 960, 630, 150, AMBER, 20)
	body += _text("CINDER MOTH", 960, 790, 44, CREAM, 6)
	body += _text("PLACEHOLDER ART · NOT FINAL", 960, 960, 34, HAZARD, 5)
	return _svg(1920, 1080, body)


func _crosshair_svg() -> String:
	return _svg(32, 32, '<circle cx="16" cy="16" r="5" fill="%s" stroke="%s" stroke-width="2.5" opacity="0.9"/>' % [CREAM, INK])


# Shown when a grapple point or grabbable item is in range (GDD 15.2).
func _crosshair_active_svg() -> String:
	return _svg(64, 64, """
<circle cx="32" cy="32" r="22" fill="none" stroke="%s" stroke-width="7"/>
<circle cx="32" cy="32" r="22" fill="none" stroke="%s" stroke-width="4"/>
<circle cx="32" cy="32" r="5" fill="%s" stroke="%s" stroke-width="2.5"/>
""" % [INK, GOLD, CREAM, INK])


# Grabs left: an open, bandaged hand.
func _grab_svg() -> String:
	return _svg(128, 128, """
<g stroke="%s" stroke-width="6" stroke-linejoin="round" fill="%s">
  <rect x="26" y="20" width="16" height="50" rx="8"/>
  <rect x="44" y="12" width="16" height="56" rx="8"/>
  <rect x="62" y="14" width="16" height="54" rx="8"/>
  <rect x="80" y="24" width="15" height="46" rx="7.5"/>
  <path d="M24 60 L98 60 L98 92 Q98 116 70 116 L52 116 Q24 116 24 92 Z"/>
  <rect x="94" y="62" width="16" height="36" rx="8" transform="rotate(-35 102 80)"/>
</g>
<rect x="24" y="78" width="74" height="14" fill="%s" stroke="%s" stroke-width="4"/>
""" % [INK, "#f2c9a0", CREAM, INK])


# Pay: one of the Goose's gold coins, stamped with an egg.
func _coin_svg() -> String:
	return _svg(128, 128, """
<circle cx="64" cy="64" r="54" fill="%s" stroke="%s" stroke-width="6"/>
<circle cx="64" cy="64" r="40" fill="none" stroke="%s" stroke-width="5"/>
<ellipse cx="64" cy="68" rx="17" ry="23" fill="%s" stroke="%s" stroke-width="4"/>
<path d="M30 40 Q40 24 58 20" fill="none" stroke="#fff6cf" stroke-width="6" stroke-linecap="round"/>
""" % [GOLD, INK, GOLD_DARK, "#ffe08a", GOLD_DARK])


# Shift clock: a candle burning down.
func _candle_svg() -> String:
	return _svg(128, 128, """
<path d="M64 6 Q82 30 74 44 Q64 54 54 44 Q46 30 64 6 Z" fill="%s" stroke="%s" stroke-width="5" stroke-linejoin="round"/>
<path d="M64 24 Q71 36 67 42 Q64 45 61 42 Q57 36 64 24 Z" fill="%s"/>
<line x1="64" y1="48" x2="64" y2="56" stroke="%s" stroke-width="5"/>
<path d="M44 56 L84 56 L84 106 L44 106 Z M44 56 L44 76 Q50 80 52 70 L52 60 M76 56 L76 82 Q80 86 84 78" fill="%s" stroke="%s" stroke-width="5" stroke-linejoin="round"/>
<path d="M20 106 L108 106 Q108 120 94 120 L34 120 Q20 120 20 106 Z" fill="%s" stroke="%s" stroke-width="5" stroke-linejoin="round"/>
""" % [ORANGE, INK, GOLD, INK, CREAM, INK, "#b06a34", INK])


# Shift boost "Greased": a drop of lard with speed lines.
func _greased_svg() -> String:
	return _svg(128, 128, """
<g stroke="%s" stroke-width="7" stroke-linecap="round">
  <line x1="8" y1="58" x2="34" y2="58"/><line x1="14" y1="78" x2="36" y2="78"/><line x1="4" y1="98" x2="34" y2="98"/>
</g>
<path d="M78 10 Q112 58 112 84 A34 34 0 0 1 44 84 Q44 58 78 10 Z" fill="%s" stroke="%s" stroke-width="6" stroke-linejoin="round"/>
<path d="M60 82 Q60 66 70 52" fill="none" stroke="#ffffff" stroke-width="7" stroke-linecap="round"/>
""" % [AMBER, CREAM, INK])


# Chase indicator: a hazard chevron pointing at the giant. Points up; rotate it in code.
func _chase_svg() -> String:
	return _svg(128, 128, """
<path d="M64 8 L116 64 L92 64 L64 34 L36 64 L12 64 Z" fill="%s" stroke="%s" stroke-width="6" stroke-linejoin="round"/>
<path d="M64 56 L116 112 L92 112 L64 82 L36 112 L12 112 Z" fill="%s" stroke="%s" stroke-width="6" stroke-linejoin="round" opacity="0.75"/>
""" % [HAZARD, INK, ORANGE, INK])


# A teammate's ping: a brass marker pin.
func _ping_svg() -> String:
	return _svg(128, 128, """
<ellipse cx="64" cy="118" rx="22" ry="6" fill="%s" opacity="0.5"/>
<path d="M64 116 Q24 70 24 48 A40 40 0 0 1 104 48 Q104 70 64 116 Z" fill="%s" stroke="%s" stroke-width="6" stroke-linejoin="round"/>
<circle cx="64" cy="48" r="16" fill="%s" stroke="%s" stroke-width="5"/>
""" % [INK, GOLD, INK, STONE_DARK, GOLD_DARK])


# --- Helpers -----------------------------------------------------------------

func _svg(w: int, h: int, body: String) -> String:
	return '<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d">\n<!-- PLACEHOLDER ART: generated by generate_placeholder_art.gd. Replace before release. -->\n%s\n</svg>\n' % [w, h, w, h, body]


# The body of an SVG document without its <svg> wrapper and comment, for nesting.
func _inner(svg: String) -> String:
	var start := svg.find("-->") + 3
	return svg.substr(start, svg.rfind("</svg>") - start)


# Centered stroke-font text. `height` is the cap height in px; dy shifts a shadow copy.
func _text(text: String, cx: float, baseline: float, height: float, color: String, width: float, dy: float = 0.0) -> String:
	var unit := height / 6.0
	var advance := 6.0 * unit
	var total := advance * text.length() - 2.0 * unit
	var x0 := cx - total / 2.0
	var top := baseline - height + dy
	var d := ""
	for i in text.length():
		var ch := text[i]
		if not GLYPHS.has(ch):
			continue
		var strokes: Array = GLYPHS[ch]
		for stroke: Array in strokes:
			for j in stroke.size():
				var p: Array = stroke[j]
				d += "%s%.1f %.1f " % ["M" if j == 0 else "L", x0 + i * advance + float(p[0]) * unit, top + float(p[1]) * unit]
	return '<path d="%s" fill="none" stroke="%s" stroke-width="%.1f" stroke-linecap="round" stroke-linejoin="round"/>\n' % [d.strip_edges(), color, width]


func _render(svg: String, width_px: int) -> Image:
	var natural := svg.get_slice('width="', 1).get_slice('"', 0).to_float()
	var img := Image.new()
	var err := img.load_svg_from_string(svg, width_px / natural)
	assert(err == OK, "SVG failed to render")
	return img


func _write_text(rel: String, text: String) -> void:
	DirAccess.make_dir_recursive_absolute(DIR + rel.get_base_dir())
	var f := FileAccess.open(DIR + rel, FileAccess.WRITE)
	f.store_string(text)


# A Windows .ico holding one PNG per size (supported since Windows Vista).
func _write_ico(rel: String, svg: String, sizes: Array[int]) -> void:
	var pngs: Array[PackedByteArray] = []
	for s in sizes:
		pngs.append(_render(svg, s).save_png_to_buffer())
	var f := FileAccess.open(DIR + rel, FileAccess.WRITE)
	f.store_16(0)
	f.store_16(1)
	f.store_16(sizes.size())
	var offset := 6 + 16 * sizes.size()
	for i in sizes.size():
		var s := sizes[i]
		f.store_8(0 if s >= 256 else s)
		f.store_8(0 if s >= 256 else s)
		f.store_8(0)
		f.store_8(0)
		f.store_16(1)
		f.store_16(32)
		f.store_32(pngs[i].size())
		f.store_32(offset)
		offset += pngs[i].size()
	for png in pngs:
		f.store_buffer(png)
