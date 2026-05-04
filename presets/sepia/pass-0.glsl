// Standard "old film" sepia tone via the well-known matrix.
void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 sep;
    sep.r = dot(c.rgb, vec3(0.393, 0.769, 0.189));
    sep.g = dot(c.rgb, vec3(0.349, 0.686, 0.168));
    sep.b = dot(c.rgb, vec3(0.272, 0.534, 0.131));
    fragColor = vec4(min(sep, vec3(1.0)), c.a);
}
