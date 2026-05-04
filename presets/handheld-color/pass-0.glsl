// Generic handheld colour correction — slight brightness lift +
// a touch of warmth (yellow shift) to recover the look of LCDs
// without backlights. Works on GBA, NDS-bottom, etc.
uniform float u_brightness;
uniform float u_warmth;

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 corrected = c.rgb * u_brightness;
    corrected.r += u_warmth * 0.5;
    corrected.g += u_warmth * 0.4;
    corrected.b -= u_warmth * 0.4;
    fragColor = vec4(clamp(corrected, vec3(0.0), vec3(1.0)), c.a);
}
