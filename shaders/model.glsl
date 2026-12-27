@header package shaders
@header import sg "lib:sokol/sokol/gfx"

@vs vs
layout(binding=0) uniform vs_params {
    mat4 view_proj;
    mat4 model;
};

in vec3 pos;
in vec3 normal;
in vec2 uv;

out vec3 v_normal;
out vec2 v_uv;

void main() {
    gl_Position = view_proj * model * vec4(pos, 1.0);
    v_normal = mat3(model) * normal;
    v_uv = uv;
}
@end

@fs fs
layout(binding=0) uniform texture2D tex;
layout(binding=0) uniform sampler smp;

in vec3 v_normal;
in vec2 v_uv;

out vec4 frag_color;

void main() {
    vec3 n = normalize(v_normal);
    float d = 0.5 + 0.5 * dot(n, normalize(vec3(0.3, 0.7, 0.5))); // fake defuse shading
    frag_color = texture(sampler2D(tex, smp), v_uv) * d;
}
@end

@program model vs fs
