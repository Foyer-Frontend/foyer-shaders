// Game Boy Color "true colour" correction. The GBC's LCD had a
// strong colour shift; ROMs were authored for the muddy display.
// This recovers what the artists intended on a modern panel.
uniform float u_lum;
uniform float u_gamma;

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 lin = pow(max(c.rgb, vec3(0.0)), vec3(u_gamma));
    // Empirical 3x3 inverse of the GBC LCD's colour matrix.
    vec3 mixed;
    mixed.r = 0.86 * lin.r + 0.13 * lin.g + 0.01 * lin.b;
    mixed.g = 0.13 * lin.r + 0.81 * lin.g + 0.06 * lin.b;
    mixed.b = 0.21 * lin.r + 0.18 * lin.g + 0.61 * lin.b;
    fragColor = vec4(mixed * u_lum, c.a);
}
