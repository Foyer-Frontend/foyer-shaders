// Aperture-grille CRT (Trinitron-style). Vertical RGB stripes —
// no horizontal mask, just scanlines. Closer to a high-end
// professional monitor than a typical home TV.
uniform float u_mask_strength;   // 0..1; 1 = full RGB separation
uniform float u_scan_strength;   // 0..1; 1 = pitch-black between rows

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float col = floor(v_uv.x * u_size.x);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 1.0 - u_scan_strength;
    float ph = mod(col, 3.0);
    vec3 mask = mix(vec3(1.0),
        vec3(ph < 1.0 ? 1.0 : 0.7,
             (ph >= 1.0 && ph < 2.0) ? 1.0 : 0.7,
             ph >= 2.0 ? 1.0 : 0.7),
        u_mask_strength);
    fragColor = vec4(c.rgb * scan * mask, c.a);
}
