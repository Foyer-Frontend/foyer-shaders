// VBA-style GBA colour matrix — alternative to the standard
// gba-color preset. Slightly less aggressive saturation pull-down,
// more luma. The default for users who run GBA on a backlit Switch
// and find the AGB-001 correction too dim.
void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 fixed_;
    fixed_.r = 0.86 * c.r + 0.10 * c.g + 0.04 * c.b;
    fixed_.g = 0.06 * c.r + 0.86 * c.g + 0.08 * c.b;
    fixed_.b = 0.13 * c.r + 0.13 * c.g + 0.74 * c.b;
    fragColor = vec4(fixed_ * 1.05, c.a);
}
