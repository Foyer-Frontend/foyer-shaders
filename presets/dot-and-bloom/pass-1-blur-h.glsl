// Same separable gaussian as soft-glow.
void main() {
    vec2 step_x = vec2(1.0 / u_size.x, 0.0);
    vec3 sum = vec3(0.0);
    sum += texture(u_tex, v_uv - step_x * 2.0).rgb * 0.06;
    sum += texture(u_tex, v_uv - step_x      ).rgb * 0.24;
    sum += texture(u_tex, v_uv               ).rgb * 0.40;
    sum += texture(u_tex, v_uv + step_x      ).rgb * 0.24;
    sum += texture(u_tex, v_uv + step_x * 2.0).rgb * 0.06;
    fragColor = vec4(sum, 1.0);
}
