// Classic alternate-row darkening. Cheap, recognisable.
//
// Intensity-tunable: 0.0 = pure pass-through, 1.0 = full scanlines.
// Default is 0.7 — bright handheld + visible-on-dock.
uniform float u_intensity;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float dark = 0.62 + (1.0 - u_intensity) * 0.38;
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : dark;
    fragColor = vec4(c.rgb * scan, c.a);
}
