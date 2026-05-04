// 1D vertical gaussian (5-tap). Reads the H-blurred output of
// pass 0; output is the fully separable 2D-blurred frame.
void main() {
    vec2 step_y = vec2(0.0, 1.0 / u_size.y);
    vec3 sum = vec3(0.0);
    sum += texture(u_tex, v_uv - step_y * 2.0).rgb * 0.06;
    sum += texture(u_tex, v_uv - step_y      ).rgb * 0.24;
    sum += texture(u_tex, v_uv               ).rgb * 0.40;
    sum += texture(u_tex, v_uv + step_y      ).rgb * 0.24;
    sum += texture(u_tex, v_uv + step_y * 2.0).rgb * 0.06;
    fragColor = vec4(sum, 1.0);
}
