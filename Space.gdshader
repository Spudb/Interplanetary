shader_type canvas_item;

uniform float grid_size = 24.0;
uniform float twinkle_speed = 2.5;
uniform float shine_sharpness = 8.0;
uniform float time_dilation = 1.0;
uniform float parallax_factor = 0.05;
uniform vec2 camera_offset = vec2(0.0);
uniform vec3 color_top = vec3(0.043, 0.051, 0.090);
uniform vec3 color_bottom = vec3(0.192, 0.106, 0.259);

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

void fragment() {
	vec2 uv = UV + camera_offset * parallax_factor;
	vec2 scaled_uv = uv * grid_size;
	
	vec2 cell_id = floor(scaled_uv);
	vec2 local_pos = fract(scaled_uv) - 0.5;
	
	float r_x = hash21(cell_id);
	float r_y = hash21(cell_id + vec2(17.3, 9.2));
	float r_glow = hash21(cell_id + vec2(41.7, 23.1));
	float r_phase = hash21(cell_id + vec2(83.9, 61.4));
	
	vec2 star_pos = (vec2(r_x, r_y) - 0.5) * 0.7;
	float dist = length(local_pos - star_pos);
	
	float presence = step(0.35, r_glow);
	float base_brightness = mix(0.25, 1.0, r_glow) * presence;
	float core_glow = clamp(0.015 / max(dist, 0.002), 0.0, 2.5) * clamp(1.0 - dist * 2.5, 0.0, 1.0);
	
	float phase = TIME * twinkle_speed * time_dilation + r_phase * 6.28;
	float wave = 0.5 + 0.5 * sin(phase);
	float twinkle = pow(wave, shine_sharpness);
	
	vec3 bg_color = mix(color_top, color_bottom, clamp(UV.x * 0.5 + UV.y * 0.5, 0.0, 1.0));
	
	vec3 star_rgb = vec3(core_glow * base_brightness * twinkle);
	COLOR = vec4(bg_color + star_rgb, 1.0);
}
