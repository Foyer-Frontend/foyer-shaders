// GBA "AGB-001" colour correction. Original GBA had no backlight
// and a green-shifted display; ROMs were authored for that. On a
// backlit modern panel the source looks washed out; this pulls it
// back toward the artists' intent.
uniform float u_lum;
uniform float u_sat;

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 fixed_;
    fixed_.r = 0.80 * c.r + 0.10 * c.g + 0.10 * c.b;
    fixed_.g = 0.10 * c.r + 0.82 * c.g + 0.08 * c.b;
    fixed_.b = 0.18 * c.r + 0.18 * c.g + 0.64 * c.b;
    // Saturation tweak around luma.
    float luma = dot(fixed_, vec3(0.299, 0.587, 0.114));
    fixed_ = mix(vec3(luma), fixed_, u_sat);
    fragColor = vec4(fixed_ * u_lum, c.a);
}
