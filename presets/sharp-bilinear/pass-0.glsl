// "Sharp bilinear" — keeps emulator pixels crisp when the screen
// resolution isn't an exact integer multiple. The classic look on
// integer-aware shaders: pixels stay aligned to the grid, only the
// fractional remainder gets bilinear-blended. Far better than pure
// bilinear, far cheaper than xBR.
void main() {
    vec2 px = v_uv * u_size;
    vec2 floored = floor(px) + 0.5;
    vec2 frac = px - floored;
    // Sharpen the transition — narrow band of bilinear blending.
    vec2 sharp = clamp(frac * 4.0 - 1.5, vec2(0.0), vec2(1.0));
    vec2 corrected = floored + sharp;
    fragColor = texture(u_tex, corrected / u_size);
}
