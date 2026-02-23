shader_type spatial;

varying vec3 vNormal;

uniform vec3 skyColour: source_color;
uniform vec3 groundColour: source_color;
uniform vec3 lightColour: source_color;

float inverseLerp(float v, float minValue, float maxValue) {
  return (v - minValue) / (maxValue - minValue);
}

float remap(float v, float inMin, float inMax, float outMin, float outMax) {
  float t = inverseLerp(v, inMin, inMax);
  return mix(outMin, outMax, t);
}

void vertex() {
	vNormal = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
}

void fragment() {
	vec3 baseColour = vec3(0.5);
	vec3 lighting = vec3(0.0);
	vec3 normal = normalize(vNormal);
	
	// Ambient
	vec3 ambient = vec3(0.5);
	
	// Hemi / sky colour	
	float hemiMix = remap(normal.y, -1.0, 1.0, 0.0, 1.0);
	vec3 hemi = mix(groundColour, skyColour, hemiMix);
	
	// Diffuse lighting
	vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
	float dp = max(0.0, dot(lightDir, normal));
	
	vec3 diffuse = dp * lightColour;
	
	lighting = ambient * 0.0 + hemi * 0.5 + diffuse * 0.5;
	
	vec3 colour = baseColour * lighting;
	ALBEDO = colour;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
