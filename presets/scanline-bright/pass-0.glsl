// Bright scanline variant — lighter contrast than the default
// scanlines preset. Half-strength dimming on alternate rows so
// the scanlines READ on a Switch panel (handheld brightness) but
// don't kill the colour budget.
uniform float u_intensity;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float dark = 1.0 - u_intensity;
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : dark;
    // Boost a little to compensate for the dimming.
    fragColor = vec4(c.rgb * scan * 1.07, c.a);
}
