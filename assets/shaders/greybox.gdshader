// Grey-box material: a flat color with a world-space grid (1 m lines, a heavier line
// every 5 m) projected from the nearest axis, so sizes read at a glance while
// building levels at giant scale.
shader_type spatial;
render_mode blend_mix, cull_back, diffuse_burley, specular_schlick_ggx;

uniform vec4 albedo : source_color = vec4(0.6, 0.6, 0.6, 1.0);
uniform vec4 line_color : source_color = vec4(0.25, 0.25, 0.25, 1.0);
uniform float cell_size = 1.0;
uniform float major_every = 5.0;
uniform float line_width = 0.015;
uniform float roughness : hint_range(0.0, 1.0) = 0.85;

varying vec3 world_pos;
varying vec3 world_normal;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

// 1.0 on a grid line, 0.0 between lines, anti-aliased with fwidth.
float grid(vec2 p, float size, float width) {
	vec2 dist = abs(fract(p / size - 0.5) - 0.5) * size;
	vec2 aa = fwidth(p);
	vec2 lines = 1.0 - smoothstep(vec2(width) - aa, vec2(width) + aa, dist);
	return max(lines.x, lines.y);
}

void fragment() {
	vec3 n = abs(world_normal);
	vec2 uv = world_pos.xy;
	if (n.x > n.y && n.x > n.z) {
		uv = world_pos.zy;
	} else if (n.y > n.z) {
		uv = world_pos.xz;
	}
	float minor = grid(uv, cell_size, line_width) * 0.45;
	float major = grid(uv, cell_size * major_every, line_width * 2.0);
	ALBEDO = mix(albedo.rgb, line_color.rgb, max(minor, major));
	ROUGHNESS = roughness;
}
