shader_type canvas_item;

uniform float u_mix_level : hint_range(0.0, 1.0) = 1.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    float gray = dot(tex_color.rgb, vec3(0.299, 0.587, 0.114));
    vec3 final_rgb = mix(tex_color.rgb, vec3(gray), u_mix_level);
    COLOR = vec4(final_rgb, tex_color.a);
}
