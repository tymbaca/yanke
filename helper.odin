#+vet explicit-allocators
package yanke

import "base:runtime"
import sapp "sokol/sokol/app"
import sg "sokol/sokol/gfx"
import "shaders"

draw_grid :: proc(ctx: ^Context, center: vec3, sections: int, interval: f32, color: Color) {
        width := f32(sections) * interval
        assert(ctx.current_cam != nil)

        start := center + {-width/2, 0, -width/2}

        // x axis lines
        line_start := start
        line_end := line_start + {width, 0, 0}
        for i in 0..=sections {
                draw_line(ctx, line_start, line_end, color)

                line_start = line_start + {0, 0, interval}
                line_end = line_start + {width, 0, 0}
        }

        // z axis lines
        line_start = start
        line_end = line_start + {0, 0, width}
        for i in 0..=sections {
                draw_line(ctx, line_start, line_end, color)
                
                line_start = line_start + {interval, 0, 0}
                line_end = line_start + {0, 0, width}
        }
}

Line_Vertex :: struct {
        pos: vec3,
        color: vec4,
}

draw_line :: proc(ctx: ^Context, start, end: vec3, color: Color) {
        assert(ctx.current_cam != nil)

        append(&ctx.line_vertices, {pos = start, color = color_to_vec4(color)})
        append(&ctx.line_vertices, {pos = end, color = color_to_vec4(color)})
        // TODO: shrink somewhere
}

flush_lines :: proc(ctx: ^Context) {
        if len(ctx.line_vertices) == 0 {
                return
        }

        assert(ctx.current_cam != nil)

        vertex_count := len(ctx.line_vertices)
        size_needed := vertex_count * size_of(Line_Vertex)

        if size_needed > ctx.line_buf_len {
                if ctx.line_buf_len > 0 {
                        sg.destroy_buffer(ctx.line_buf)
                }

                ctx.line_buf = sg.make_buffer({
                        usage = {write_transient = true},
                        size = auto_cast size_needed,
                })
                ctx.line_buf_len = size_needed
        }

	sg.write_buffer_transient({
		dst = {buffer = ctx.line_buf},
		src = {data = {ptr = raw_data(ctx.line_vertices), size = auto_cast size_needed}},
                size = auto_cast size_needed,
	})
        clear(&ctx.line_vertices)
	
        sg.apply_pipeline(ctx.line_pipeline)
        sg.apply_bindings({
                vertex_buffers = {0 = ctx.line_buf},
        })

        aspect := sapp.widthf() / sapp.heightf()
        camera_matrix := camera_to_matrix(ctx.current_cam.?, aspect)

        vs_params := shaders.Line_Vs_Params{
                view_proj = transmute([16]f32)(camera_matrix),
        }
        sg.apply_uniforms(shaders.UB_line_vs_params, range(&vs_params))

        sg.draw(0, vertex_count, 1)
}
