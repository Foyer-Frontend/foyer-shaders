// 1D horizontal gaussian (5-tap). Output of pass 0 is "the source
// blurred horizontally"; pass 1 picks that up and blurs vertically
// for a separable 2D blur. Pass 2 mixes the blurred result back
// onto the original frame.
//
// NOTE on availability of the original frame: u_tex in pass 0 is
// the input frame, so we just blur it. The combine pass will
// re-sample the *blurred* output via u_tex; to recover the
// original we copy it through unchanged in the alpha channel.
void main() {
    vec2 step_x = vec2(1.0 / u_size.x, 0.0);
    vec3 sum = vec3(0.0);
    sum += texture(u_tex, v_uv - step_x * 2.0).rgb * 0.06;
    sum += texture(u_tex, v_uv - step_x      ).rgb * 0.24;
    sum += texture(u_tex, v_uv               ).rgb * 0.40;
    sum += texture(u_tex, v_uv + step_x      ).rgb * 0.24;
    sum += texture(u_tex, v_uv + step_x * 2.0).rgb * 0.06;
    // Stash the original luma in alpha so combine can mix back.
    float l = dot(texture(u_tex, v_uv).rgb, vec3(0.299, 0.587, 0.114));
    fragColor = vec4(sum, l);
}
