#+vet explicit-allocators
package yanke

import "base:runtime"
import "shaders"
import sapp "sokol/sokol/app"
import sg "sokol/sokol/gfx"

draw_grid :: proc(ctx: ^Context, center: vec3, sections: int, interval: f32, color: Color) {
	width := f32(sections) * interval
	assert(ctx.current_cam != nil)

	start := center + {-width / 2, 0, -width / 2}

	// x axis lines
	line_start := start
	line_end := line_start + {width, 0, 0}
	for i in 0 ..= sections {
		draw_line(ctx, line_start, line_end, color)

		line_start = line_start + {0, 0, interval}
		line_end = line_start + {width, 0, 0}
	}

	// z axis lines
	line_start = start
	line_end = line_start + {0, 0, width}
	for i in 0 ..= sections {
		draw_line(ctx, line_start, line_end, color)

		line_start = line_start + {interval, 0, 0}
		line_end = line_start + {0, 0, width}
	}
}

Line_Vertex :: struct {
	pos:   vec3,
	color: vec4,
}

@(private)
Line_Batch :: struct {
	view_proj: mat4,
	first:     int,
	count:     int,
}

draw_line :: proc(ctx: ^Context, start, end: vec3, color: Color) {
	assert(ctx.current_cam != nil)

	first := len(ctx.line_vertices)
	append(&ctx.line_vertices, {pos = start, color = color_to_vec4(color)})
	append(&ctx.line_vertices, {pos = end, color = color_to_vec4(color)})
	view_proj := camera_to_matrix(ctx.current_cam.?, sapp.widthf() / sapp.heightf())
	if len(ctx.line_batches) == 0 || ctx.line_batches[len(ctx.line_batches)-1].view_proj != view_proj {
		append(&ctx.line_batches, Line_Batch{view_proj = view_proj, first = first, count = 2})
	} else {
		ctx.line_batches[len(ctx.line_batches)-1].count += 2
	}
}

@(private)
flush_lines :: proc(ctx: ^Context) {
	if len(ctx.line_vertices) == 0 {
		return
	}

	vertex_count := len(ctx.line_vertices)
	size_needed := vertex_count * size_of(Line_Vertex)

	if ctx.line_flushed {
		sg.destroy_buffer(ctx.line_buf)
		ctx.line_buf = {}
		ctx.line_buf_len = 0
		ctx.line_flushed = false
	}

	if size_needed > ctx.line_buf_len {
		if ctx.line_buf_len > 0 {
			sg.destroy_buffer(ctx.line_buf)
		}

		ctx.line_buf = sg.make_buffer(
			{usage = {write_transient = true}, size = auto_cast size_needed},
		)
		ctx.line_buf_len = size_needed
	}

	sg.write_buffer_transient(
		{
			dst = {buffer = ctx.line_buf},
			src = {data = {ptr = raw_data(ctx.line_vertices), size = auto_cast size_needed}},
			size = auto_cast size_needed,
		},
	)
	clear(&ctx.line_vertices)

	sg.apply_pipeline(ctx.line_pipeline)
	sg.apply_bindings({vertex_buffers = {0 = ctx.line_buf}})
	for batch in ctx.line_batches {
		vs_params := shaders.Line_Vs_Params {
			view_proj = transmute([16]f32)batch.view_proj,
		}
		sg.apply_uniforms(shaders.UB_line_vs_params, range(&vs_params))
		sg.draw(batch.first, batch.count, 1)
	}
	clear(&ctx.line_batches)
	ctx.line_flushed = true
}
