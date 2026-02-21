shader_type spatial;
render_mode unshaded, cull_disabled;

void vertex() {
}

void fragment() {
	vec4 colour = vec4(1.0, 1.0, 1.0, 0.0);
	
	float dist = distance(UV, vec2(0.5, 0.5));
	if(dist < 0.4) {
		colour = vec4((0.4 - dist)+0.1, 0.0, 0.0, (0.4 - dist));
	}
	
	ALBEDO = colour.rgb;
	ALPHA = colour.a * abs(sin(TIME*2.0))/2.0;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
