#+vet explicit-allocators
package yanke

import "core:math/linalg"
import "core:math"
import "base:runtime"
import sg "sokol/sokol/gfx"
import sglue "sokol/sokol/glue"
import simgui "sokol/sokol/imgui"

Context :: struct {
	// allocator can be used directly
	allocator:        runtime.Allocator,
	model_pipeline:   sg.Pipeline,
	line_pipeline:    sg.Pipeline,
	line_buf:         sg.Buffer,
	line_buf_len:     int,
	line_vertices:    [dynamic]Line_Vertex,
	line_batches:     [dynamic]Line_Batch,
	model_commands:   [dynamic]Model_Command,
	texture_pipeline: sg.Pipeline,
	texture_buf:      sg.Buffer,
	texture_buf_len:  int,
	texture_vertices:        [dynamic]Texture_Vertex,
	texture_sorted_vertices: [dynamic]Texture_Vertex,
	texture_commands:        [dynamic]Texture_Command,
	texture_layer:           int,
	line_flushed:     bool,
	texture_flushed:  bool,
	debug_2d:         bool,
	debug_2d_color:   Color,
	debug2d_vertices: [dynamic]Line_Vertex,
	debug2d_buf:      sg.Buffer,
	debug2d_buf_len:  int,
	debug2d_flushed:  bool,
	current_cam:      Maybe(Camera),
	current_cam_2d:   Maybe(Camera_2D),
	clear_color:      Color,
	pass_started:     bool,
	sampler:          sg.Sampler,
	white_texture:    Texture,
	keys_down:        #sparse[Keycode]Key_Event,
	keys_up:          #sparse[Keycode]Key_Event,
	mouse_absolute:   vec2,
	mouse_delta:      vec2,
	mouse_down:       [Mouse_Button]Key_Event,
	mouse_up:         [Mouse_Button]Key_Event,
	mouse_scroll:     vec2,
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
RED :: Color{255, 0, 0, 255}
GREEN :: Color{0, 255, 0, 255}
BLUE :: Color{0, 0, 255, 255}

color_to_vec4 :: proc(color: Color) -> (result: vec4) {
	for val, i in color {
		result[i] = f32(val) / 255.0
	}

	return result
}

vec4_to_color :: proc(v: vec4) -> Color {
        v := linalg.clamp(v, {0, 0, 0, 0}, {1, 1, 1, 1})
        return {u8(v.r * 255), u8(v.g * 255), u8(v.b * 255), u8(v.a * 255)}
}

// Compatibility markers: presentation happens automatically after the user loop.
begin_frame :: proc(ctx: ^Context) {}
end_frame :: proc(ctx: ^Context) {}

@(private)
ensure_pass :: proc(ctx: ^Context) {
	if ctx.pass_started do return
	c := color_to_vec4(ctx.clear_color)
	action := sg.Pass_Action {
		colors = {0 = {load_action = .CLEAR, clear_value = {r = c.x, g = c.y, b = c.z, a = c.w}}},
	}
	sg.begin_pass({action = action, swapchain = sglue.swapchain()})
	ctx.pass_started = true
}

set_layer :: proc(ctx: ^Context, layer: int) {
	ctx.texture_layer = layer
}

clear_background :: proc(ctx: ^Context, color: Color) {
	ctx.clear_color = color
}

@(private)
present_frame :: proc(ctx: ^Context) {
	assert(!ctx.pass_started)

	simgui.flush()
	ensure_pass(ctx)
	flush_models(ctx)
	flush_lines(ctx)
	flush_textures(ctx)
	flush_debug_2d(ctx)
	simgui.draw()

	sg.end_pass()
	sg.commit()
	ctx.pass_started = false
	ctx.line_flushed = false
	ctx.texture_flushed = false
	ctx.debug2d_flushed = false
}
