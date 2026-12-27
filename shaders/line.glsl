@header package shaders
@header import sg "lib:sokol/sokol/gfx"

@vs vs
layout(binding=0) uniform line_vs_params {
    mat4 view_proj;
};

in vec3 pos;
in vec4 color;
out vec4 v_color;

void main() {
    gl_Position = view_proj * vec4(pos, 1.0);
    v_color = color;
}
@end

@fs fs
in vec4 v_color;
out vec4 frag_color;

void main() {
    frag_color = v_color;
}
@end

@program line vs fs
