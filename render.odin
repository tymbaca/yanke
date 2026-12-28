#+vet explicit-allocators
package yanke

import "base:runtime"
import sg "sokol/sokol/gfx"
import sglue "sokol/sokol/glue"
import simgui "sokol/sokol/imgui"

Context :: struct {
        // allocator can be used directly
	allocator: runtime.Allocator,

	model_pipeline:   sg.Pipeline,
	line_pipeline:    sg.Pipeline,
	line_buf:         sg.Buffer,
	line_buf_len:     int,
	line_vertices:    [dynamic]Line_Vertex,
	texture_pipeline: sg.Pipeline,
	texture_buf:      sg.Buffer,
	texture_buf_len:  int,
	texture_vertices: [dynamic]Texture_Vertex,
	texture_draws:    [dynamic]Texture_Draw,
	line_flushed:     bool,
	texture_flushed:  bool,

        current_cam:    Maybe(Camera),
        current_cam_2d: Maybe(Camera_2D),

	pass_action: sg.Pass_Action,
	sampler:     sg.Sampler,

	keys_down:      #sparse[Keycode]Key_Event,
	keys_up:        #sparse[Keycode]Key_Event,
	mouse_absolute: vec2,
	mouse_delta:    vec2,
	mouse_down:     [Mouse_Button]Key_Event,
	mouse_up:       [Mouse_Button]Key_Event,
}

Window_Desc :: struct {
	title:  cstring,
	width:  i32,
	height: i32,
}

@(private)
Key_Event :: struct {
	on:    bool,
	frame: u64,
}

vec4 :: [4]f32
vec3 :: [3]f32
vec2 :: [2]f32

Color :: [4]u8

WHITE :: Color{255, 255, 255, 255}
BLACK :: Color{0, 0, 0, 255}

color_to_vec4 :: proc(color: Color) -> (result: vec4) {
	for val, i in color {
		result[i] = f32(val) / 255.0
	}

	return result
}

begin_frame :: proc(r: ^Context) {
        simgui.flush()
	sg.begin_pass({action = r.pass_action, swapchain = sglue.swapchain()})
}

end_frame :: proc(ctx: ^Context) {
        flush_lines(ctx)
        flush_textures(ctx)
        ctx.line_flushed = false
        ctx.texture_flushed = false
        simgui.draw()

	sg.end_pass()
	sg.commit()
}
