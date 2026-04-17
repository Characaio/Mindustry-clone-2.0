shader_type canvas_item;

instance uniform vec4 CorHighlight : source_color;
instance uniform vec4 CorBase : source_color;
instance uniform vec4 CorSombra : source_color;

/*


*/
void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	
	if (tex.r >= 0.9){
		tex.rgb = CorHighlight.rgb;
	} else if(tex.r > 0.62){
		tex.rgb = CorBase.rgb;
	}else{
		tex.rgb = CorSombra.rgb;
	}
	
	COLOR = tex;
}
