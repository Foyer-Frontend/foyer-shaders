// Easymode CRT pass 1: vertical scanline beam profile. Reads the
// horizontally-resolved frame produced by pass 0, applies a soft
// gaussian-shaped scanline.
uniform float u_scan;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float py = v_uv.y * u_size.y;
    float fy = fract(py);
    // Beam profile: gaussian centered on the row centre.
    float d = abs(fy - 0.5) * 2.0;
    float beam = exp(-d * d * 4.0);
    float scan = mix(1.0 - u_scan, 1.0, beam);
    fragColor = vec4(c.rgb * scan, c.a);
}
