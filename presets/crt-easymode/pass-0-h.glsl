// Easymode CRT pass 0: horizontal sharpening + RGB phosphor mask.
// Picks each pixel's nearest-neighbour reading along X (so it stays
// "blocky" horizontally) but supplies the mask for the V pass.
uniform float u_sharp;
uniform float u_mask;

void main() {
    // Quantise X so each emulator pixel reads as one CRT cell.
    vec2 px = v_uv * u_size;
    float fx = fract(px.x);
    float dx = clamp(fx * u_sharp - (u_sharp - 1.0) * 0.5, 0.0, 1.0);
    px.x = floor(px.x) + dx;
    vec4 c = texture(u_tex, px / u_size);

    float col = floor(v_uv.x * u_size.x);
    float ph = mod(col, 3.0);
    vec3 mask = mix(vec3(1.0),
        vec3(ph < 1.0 ? 1.0 : 0.78,
             (ph >= 1.0 && ph < 2.0) ? 1.0 : 0.78,
             ph >= 2.0 ? 1.0 : 0.78),
        u_mask);
    fragColor = vec4(c.rgb * mask, c.a);
}
