// crt-geom — geometry-corrected CRT. Approximation of the famous
// libretro slang preset: barrel-distorted screen + soft scanlines
// + RGB phosphor mask + corner darkening. One pass for cost.
uniform float u_curvature;
uniform float u_corner;
uniform float u_scan;
uniform float u_mask;
uniform float u_brightness;

vec2 curve(vec2 uv) {
    uv = uv * 2.0 - 1.0;
    vec2 offset = abs(uv.yx) / vec2(8.0 - u_curvature * 60.0,
                                    6.0 - u_curvature * 60.0);
    uv = uv + uv * offset * offset;
    return uv * 0.5 + 0.5;
}

float corner_mask(vec2 uv) {
    vec2 d = min(uv, vec2(1.0) - uv);
    float c = min(d.x, d.y);
    return smoothstep(0.0, u_corner, c);
}

void main() {
    vec2 uv = curve(v_uv);
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    vec4 c = texture(u_tex, uv);

    float row = floor(uv.y * u_size.y);
    float col = floor(uv.x * u_size.x);
    float scan = mod(row, 2.0) < 1.0 ? 1.0 : 1.0 - u_scan;
    float ph = mod(col, 3.0);
    vec3 mask = mix(vec3(1.0),
        vec3(ph < 1.0 ? 1.0 : 0.7,
             (ph >= 1.0 && ph < 2.0) ? 1.0 : 0.7,
             ph >= 2.0 ? 1.0 : 0.7),
        u_mask);
    float corner = corner_mask(uv);
    fragColor = vec4(c.rgb * scan * mask * u_brightness * corner, c.a);
}
