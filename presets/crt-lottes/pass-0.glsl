// Lottes-style CRT — barrel distortion + scanlines + shadow-mask.
// Cribbed from Timothy Lottes' presentation. Approximates the look
// of a curved-glass tube without the cost of full Royale.
uniform float u_warp_x;
uniform float u_warp_y;
uniform float u_mask;
uniform float u_scan;
uniform float u_brightness;

vec2 warp(vec2 uv) {
    uv = uv * 2.0 - 1.0;
    vec2 d = vec2(u_warp_x, u_warp_y);
    uv *= 1.0 + (uv.yx * uv.yx) * d;
    return uv * 0.5 + 0.5;
}

void main() {
    vec2 uv = warp(v_uv);
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    vec4 c = texture(u_tex, uv);

    float row = floor(uv.y * u_size.y);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 1.0 - u_scan;

    float col = floor(uv.x * u_size.x);
    float ph = mod(col, 3.0);
    vec3 mask = mix(vec3(1.0),
        vec3(ph < 1.0 ? 1.0 : 0.7,
             (ph >= 1.0 && ph < 2.0) ? 1.0 : 0.7,
             ph >= 2.0 ? 1.0 : 0.7),
        u_mask);

    fragColor = vec4(c.rgb * scan * mask * u_brightness, c.a);
}
