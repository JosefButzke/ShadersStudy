shader_type spatial;
render_mode unshaded, cull_disabled;

uniform sampler2D _texture;
uniform vec3 base_colour: source_color;
uniform vec3 detail_colour: source_color;
uniform float texture_intensity: hint_range(0.0, 1.0, 0.1);
uniform float animation_speed: hint_range(0.1, 1.0, 0.1);

varying vec3 vColour;

void vertex() {
	vec4 vUv = texture(_texture, UV);
	float noise = vUv.a ;
	vec3 original_position = VERTEX;
	vec3 p = original_position + original_position * (noise * texture_intensity);
	
	//alpha = distance(p, VERTEX * (vec3(1.0, 1.0, 1.0)) * vec3(15.0, 5.0, 5.0)) > 9.0 ? 1.0 : 0.3;

	float dist = distance(p, original_position); // 0.0 - 1.0
	vColour = mix(base_colour, detail_colour, dist);
	
	VERTEX = p * vec3(5.0, 5.0, 15.0) * 3.0;
}

void fragment() {
	ALBEDO = vColour;
	ALPHA = animation_speed;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
