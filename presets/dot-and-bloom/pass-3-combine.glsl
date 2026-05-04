// Combine: blurred = "the dot grid lit + blurred". The result IS
// the bloom-only frame; we add it to itself x glow factor for a
// "phosphor glow" without access to the original sample.
uniform float u_glow;

void main() {
    vec3 blur = texture(u_tex, v_uv).rgb;
    vec3 highlight = max(blur - 0.4, vec3(0.0)) * 1.5;
    fragColor = vec4(blur + highlight * u_glow, 1.0);
}
