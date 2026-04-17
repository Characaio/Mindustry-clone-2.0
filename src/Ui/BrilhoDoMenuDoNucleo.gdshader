shader_type canvas_item;

instance uniform float brilho = 0.45;

void fragment() {
	if (COLOR.a <= 0.58){
		COLOR = vec4(
			vec3(COLOR.rgb)*4.0*sin(brilho*3.0),COLOR.a)
			;
	}
}
