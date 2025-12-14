shader_type canvas_item;

uniform float radius : hint_range(1.0, 10.0) = 3.0;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {
    vec2 texel_size = SCREEN_PIXEL_SIZE * radius;
    vec4 sum = vec4(0.0);

    // 9-sample blur (simple but effective)
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2(-1.0, -1.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 0.0, -1.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 1.0, -1.0));

    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2(-1.0,  0.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 0.0,  0.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 1.0,  0.0));

    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2(-1.0,  1.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 0.0,  1.0));
    sum += texture(SCREEN_TEXTURE, SCREEN_UV + texel_size * vec2( 1.0,  1.0));

    vec4 blurred = sum / 9.0;

    
    COLOR = blurred * vec4(0.5, 0.5, 0.5, 1.0);
}
