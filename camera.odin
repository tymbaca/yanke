#+vet explicit-allocators
package yanke

import "core:math/linalg"
import sapp "sokol/sokol/app"

Camera :: struct #all_or_none {
        up: vec3,
        pos: vec3,
        look: vec3,
        fovy: f32,
}

mat4 :: linalg.Matrix4x4f32

camera_to_matrix :: proc(cam: Camera, aspect: f32) -> mat4 {
        view := linalg.matrix4_look_at(cam.pos, cam.look, cam.up)
        proj := linalg.matrix4_perspective(cam.fovy, aspect, 0.1, 1000)

        return proj * view
}

begin_camera :: proc(ctx: ^Context, cam: Camera) {
        ctx.current_cam = cam
}

end_camera :: proc(ctx: ^Context) {
        ctx.current_cam = nil
}

Camera_2D :: struct {
	offset:   vec2, // Camera offset (displacement from target)
	target:   vec2, // Camera target (rotation and zoom origin)
	rotation: f32,  // Camera rotation in degrees
	zoom:     f32,  // Camera zoom (scaling), should be 1.0f by default
}

begin_camera_2d :: proc(ctx: ^Context, cam: Camera_2D) {
        ctx.current_cam_2d = cam
        ctx.texture_layer += 1
}

end_camera_2d :: proc(ctx: ^Context) {
        if ctx.current_cam_2d != nil {
                ctx.texture_layer += 1
        }
        ctx.current_cam_2d = nil
}

window_size :: proc(ctx: ^Context) -> [2]f32 {
        return {sapp.widthf(), sapp.heightf()}
}
