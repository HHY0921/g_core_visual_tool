shader_type canvas_item;

uniform float u_time = 0.0;
uniform float u_scale = 20.0;
uniform float u_speed = 2.0;
uniform float u_color_intensity = 1.0;

// 簡單的偽隨機雜訊
float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

void fragment() {
    vec2 grid_uv = floor(UV * u_scale);
    float t = floor(u_time * u_speed); // 階梯狀時間，更有復古雜訊感
    
    // 分別為 R, G, B 產生不同的雜訊值
    float r = hash(grid_uv + vec2(t, 1.0));
    float g = hash(grid_uv + vec2(t + 17.3, 2.0));
    float b = hash(grid_uv + vec2(t + 43.7, 3.0));
    
    vec3 noise_col = vec3(r, g, b);
    // 控制色彩飽和度（0 為黑白雜訊，1 為全彩雜訊）
    float gray = dot(noise_col, vec3(0.299, 0.587, 0.114));
    vec3 final_col = mix(vec3(gray), noise_col, u_color_intensity);
    
    COLOR = vec4(final_col, 1.0);
}
