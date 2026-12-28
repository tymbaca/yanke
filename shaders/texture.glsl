@header package shaders
@header import sg "../sokol/sokol/gfx"

@vs vs
layout(binding=0) uniform texture_vs_params {
    mat4 view_proj;
};

in vec2 pos;
in vec2 uv;
in vec4 color;

out vec2 v_uv;
out vec4 v_color;

void main() {
    gl_Position = view_proj * vec4(pos, 0.0, 1.0);
    v_uv = uv;
    v_color = color;
}
@end

@fs fs
layout(binding=0) uniform texture2D src_tex;
layout(binding=0) uniform sampler src_smp;

in vec2 v_uv;
in vec4 v_color;

out vec4 frag_color;

void main() {
    frag_color = texture(sampler2D(src_tex, src_smp), v_uv) * v_color;
}
@end

@program texture vs fs
