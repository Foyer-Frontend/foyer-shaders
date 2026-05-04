// crt-zfast: smallest possible CRT shader. Just scanlines + slight
// brightness pull-up — no mask, no warp. Use this when GPU budget
// matters more than accuracy.
uniform float u_brightness;

void main() {
    vec4 c = texture(u_tex, v_uv);
    float row = floor(v_uv.y * u_size.y);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 0.65;
    fragColor = vec4(c.rgb * scan * u_brightness, c.a);
}
