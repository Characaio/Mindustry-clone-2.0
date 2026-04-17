shader_type canvas_item;

instance uniform float progresso : hint_range(0.0, 1.0);
uniform sampler2D textura;
uniform vec4 CorDoTime : source_color;

//void vertex() {
	//VERTEX = VERTEX * clamp(progresso*2.0,1.0,100.0);
//}

void fragment() {
	vec4 cor = texture(TEXTURE,UV);
	vec2 uv = UV;
	float d = abs(uv.x - 0.5) + abs(uv.y - 0.5);
	float mask = step(-d, -progresso);
	cor *= CorDoTime;
	COLOR = cor * mask;
}
