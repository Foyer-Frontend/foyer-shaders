// Rec.601 luma — same as broadcast TV monochrome.
void main() {
    vec4 c = texture(u_tex, v_uv);
    float luma = dot(c.rgb, vec3(0.299, 0.587, 0.114));
    fragColor = vec4(vec3(luma), c.a);
}
