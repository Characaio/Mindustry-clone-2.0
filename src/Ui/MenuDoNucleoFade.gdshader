shader_type canvas_item;

instance uniform float progresso : hint_range(0.0, 1.0);
instance uniform vec4 cor : source_color;

void fragment() {
    vec2 uv = UV;
    float d = abs(uv.x - 0.5) + abs(uv.y - 0.5);
    float mask = step(-d, -progresso);
    COLOR = cor * mask;
	if (COLOR.r > 0.0){
		COLOR.a = 1.0;
	}
}
