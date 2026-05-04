// Shadow-mask CRT. The classic North-American TV mask: triangular
// arrangement of RGB phosphor dots. Approximated here as a 6x2
// repeating pattern that gives that "dot-pitch" feel without the
// algorithmic cost of a real triangular grid.
uniform float u_dim;   // off-pixel brightness (0..1)
uniform float u_scan;  // scanline strength (0..1)

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float col = floor(v_uv.x * u_size.x);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 1.0 - u_scan;

    // 6x2 dot pattern — three colour groups side by side, offset by
    // half a triple every other line.
    float ph = mod(col + (mod(row, 4.0) < 2.0 ? 0.0 : 1.5), 3.0);
    vec3 mask = vec3(
        ph < 1.0                ? 1.0 : u_dim,
        (ph >= 1.0 && ph < 2.0) ? 1.0 : u_dim,
        ph >= 2.0               ? 1.0 : u_dim);
    fragColor = vec4(c.rgb * scan * mask, c.a);
}
