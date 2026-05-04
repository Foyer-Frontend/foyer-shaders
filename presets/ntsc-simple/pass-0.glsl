// Lightweight NTSC-composite imitation. Real NTSC shaders run a
// YIQ encode/decode + bandpass. This is the cheap version: chroma
// blur sideways + dot-crawl artifacting at colour transitions.
uniform float u_artifact;  // 0..1; intensity of the dot-crawl pattern
uniform float u_fringe;    // 0..1; chroma blur radius

void main() {
    vec2 px = vec2(1.0 / u_size.x, 0.0);

    // Sample neighbours for chroma fringe.
    vec3 left  = texture(u_tex, v_uv - px).rgb;
    vec3 right = texture(u_tex, v_uv + px).rgb;
    vec3 c     = texture(u_tex, v_uv).rgb;

    // Chroma blur: lerp colour info across neighbours, keep luma sharp.
    float luma = dot(c, vec3(0.299, 0.587, 0.114));
    vec3  chr  = c - vec3(luma);
    chr = mix(chr,
        (left + right) * 0.5 - vec3(dot((left+right) * 0.5,
            vec3(0.299, 0.587, 0.114))),
        u_fringe);
    vec3 mixed = vec3(luma) + chr;

    // Dot crawl: alternating brightness wave on every other line.
    float row = floor(v_uv.y * u_size.y);
    float col = floor(v_uv.x * u_size.x);
    float wave = sin(col * 1.0471975 + row * 3.14159) * 0.5 + 0.5; // 60deg
    mixed = mix(mixed, mixed * (0.85 + 0.15 * wave), u_artifact);

    fragColor = vec4(mixed, 1.0);
}
