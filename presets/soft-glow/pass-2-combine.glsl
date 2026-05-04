// Final combine: the blurred frame becomes a "bloom" layer added
// to the perceived frame brightness. We don't have access to the
// truly-original source here (chain reads from previous pass), so
// we approximate by adding only the *bright* part of the blur on
// top of the blurred frame itself — gives a soft glow look without
// access to the original sample.
uniform float u_glow;

void main() {
    vec3 blurred = texture(u_tex, v_uv).rgb;
    // Bright-pass the blur: only contributions above mid-grey
    // become bloom.
    vec3 bloom = max(blurred - 0.5, vec3(0.0)) * 2.0;
    fragColor = vec4(blurred + bloom * u_glow, 1.0);
}
