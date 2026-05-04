// Slot-mask CRT. Common European TV mask — vertically-elongated
// RGB strips with horizontal gaps every other row. Reads as a
// hybrid between aperture and shadow.
uniform float u_dim;
uniform float u_scan;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float col = floor(v_uv.x * u_size.x);

    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 1.0 - u_scan;
    float ph   = mod(col + mod(floor(row / 2.0), 2.0) * 1.5, 3.0);

    // Slot effect: every fourth row is a "gap" — additional dim.
    float gap = mod(row, 4.0) < 1.0 ? 0.85 : 1.0;

    vec3 mask = vec3(
        ph < 1.0                ? 1.0 : u_dim,
        (ph >= 1.0 && ph < 2.0) ? 1.0 : u_dim,
        ph >= 2.0               ? 1.0 : u_dim);
    fragColor = vec4(c.rgb * scan * gap * mask, c.a);
}
