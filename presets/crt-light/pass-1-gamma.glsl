// CRT pass 1: gamma + brightness recovery. The mask pass above
// noticeably dims the image; this pulls it back so the panel
// brightness on Switch is comparable to the no-shader case.
uniform float u_gamma;
uniform float u_brightness;

void main() {
    vec4 c = texture(u_tex, v_uv);
    vec3 lin = pow(max(c.rgb, vec3(0.0)), vec3(u_gamma));
    fragColor = vec4(lin * u_brightness, c.a);
}
