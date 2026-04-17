shader_type canvas_item;

instance uniform float hp: hint_range(0.0,1.0);

instance uniform vec3 color_low : source_color;
instance uniform vec3 color_high : source_color;



void fragment() {
	float value = UV.y;
	float mask = step(value, hp);
	COLOR = vec4(mix(color_high,color_low, mask),0.85);

}
