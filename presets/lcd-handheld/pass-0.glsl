// 2x2 LCD subpixel grid + a faint cyan tint. Looks right on
// already-pixel-doubled handheld output (NES, GB, GBA) and stays
// recognisable on bigger systems too.
uniform float u_grid;   // 0.0 = no grid, 1.0 = full ON/off contrast
uniform float u_tint;   // 0.0..1.0 — strength of the cool tint

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float col = floor(v_uv.x * u_size.x);
    bool x_lit = mod(col, 2.0) < 1.0;
    bool y_lit = mod(row, 2.0) < 1.0;
    float k = (x_lit && y_lit) ? 1.0 : (1.0 - u_grid * 0.3);

    vec3 tinted = c.rgb;
    tinted.r *= 1.0 - u_tint * 0.10;
    tinted.b *= 1.0 + u_tint * 0.10;
    fragColor = vec4(tinted * k, c.a);
}
