// Game Boy Pocket palette — neutral 4-shade greyscale ramp. The
// Pocket dropped the green tint of the original DMG; this is its
// closest-to-grey LCD look.
const vec3 PAL[4] = vec3[](
    vec3(0.866, 0.875, 0.804),
    vec3(0.612, 0.620, 0.557),
    vec3(0.310, 0.318, 0.275),
    vec3(0.090, 0.094, 0.067));

void main() {
    vec4 c = texture(u_tex, v_uv);
    float luma = dot(c.rgb, vec3(0.299, 0.587, 0.114));
    int bin = 3 - int(clamp(luma * 4.0, 0.0, 3.999));
    fragColor = vec4(PAL[bin], c.a);
}
