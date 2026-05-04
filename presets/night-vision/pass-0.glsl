// Phosphor-green night-vision look. Luma → green tint + cheap
// hash-based grain modulated by frame counter for a moving texture.
uniform float u_grain;
uniform float u_glow;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void main() {
    vec4 c = texture(u_tex, v_uv);
    float luma = dot(c.rgb, vec3(0.299, 0.587, 0.114));
    float n = (hash(v_uv * u_size + vec2(u_frame)) - 0.5) * u_grain;
    float v = clamp(luma * u_glow + n, 0.0, 1.0);
    fragColor = vec4(0.05 + 0.10 * v, v, 0.10 + 0.10 * v, c.a);
}
