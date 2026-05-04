// Plain radial vignette — darkens the corners. Useful by itself or
// stacked over a CRT shader (drop into a multi-pass JSON manifest).
uniform float u_amount;     // 0..1
uniform float u_softness;   // 0..1, how gradual the falloff is

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec2 d = v_uv - 0.5;
    float r = dot(d, d) * 4.0;          // 0 at centre, 1 at corner
    float v = smoothstep(1.0 - u_softness, 1.0 + u_softness, r);
    fragColor = vec4(c.rgb * (1.0 - v * u_amount), c.a);
}
