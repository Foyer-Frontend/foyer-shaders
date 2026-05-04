// CRT pass 0: scanlines + 3-column RGB phosphor mask.
// Subsequent gamma pass picks up where this leaves off.
uniform float u_mask_strength;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row  = floor(v_uv.y * u_size.y);
    float col  = floor(v_uv.x * u_size.x);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 0.62;
    float ph   = mod(col, 3.0);
    vec3  mask = vec3(
        ph < 1.0                     ? 1.0 : u_mask_strength,
        (ph >= 1.0 && ph < 2.0)      ? 1.0 : u_mask_strength,
        ph >= 2.0                    ? 1.0 : u_mask_strength);
    fragColor = vec4(c.rgb * scan * mask, c.a);
}
