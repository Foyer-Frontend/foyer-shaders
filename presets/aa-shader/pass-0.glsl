// Cheap edge-aware anti-aliasing. Detects high-contrast neighbours
// and softly blends in their colour. Doesn't try to reconstruct
// pixel edges (xBR territory) — just smooths jaggies without
// turning the frame into mush.
void main() {
    vec2 px = vec2(1.0 / u_size.x, 1.0 / u_size.y);
    vec3 c  = texture(u_tex, v_uv).rgb;
    vec3 n  = texture(u_tex, v_uv + vec2(0.0, -px.y)).rgb;
    vec3 s  = texture(u_tex, v_uv + vec2(0.0,  px.y)).rgb;
    vec3 e  = texture(u_tex, v_uv + vec2( px.x, 0.0)).rgb;
    vec3 w  = texture(u_tex, v_uv + vec2(-px.x, 0.0)).rgb;
    float lum_c = dot(c, vec3(0.299, 0.587, 0.114));
    float lum_n = dot(n, vec3(0.299, 0.587, 0.114));
    float lum_s = dot(s, vec3(0.299, 0.587, 0.114));
    float lum_e = dot(e, vec3(0.299, 0.587, 0.114));
    float lum_w = dot(w, vec3(0.299, 0.587, 0.114));
    float diff = max(max(abs(lum_c - lum_n), abs(lum_c - lum_s)),
                     max(abs(lum_c - lum_e), abs(lum_c - lum_w)));
    float k = clamp(diff * 4.0, 0.0, 1.0);
    vec3 blur = (n + s + e + w) * 0.25;
    fragColor = vec4(mix(c, blur, k * 0.5), 1.0);
}
