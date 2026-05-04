// Pass 0: dot-grid mask. Each emulator pixel becomes a small
// circle of light; gaps between dots go dark. Combined with the
// blur passes that follow, you get a "phosphor dot" feel.
uniform float u_dot_size;   // 1.0 = pixel-tight, larger = softer

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec2 px = v_uv * u_size;
    vec2 frac = fract(px) - 0.5;
    float r = length(frac);
    float dot = 1.0 - smoothstep(0.5 / u_dot_size, 0.5, r);
    fragColor = vec4(c.rgb * dot, c.a);
}
