#+vet explicit-allocators
package yanke

import "core:c"
import "core:image"
import "core:math"
import "core:math/linalg"
import "core:slice"
import sapp "sokol/sokol/app"
import sg "sokol/sokol/gfx"
import "shaders"

Texture :: struct {
	width:  int,
	height: int,
	view:   sg.View,
	image:  sg.Image,
}

Rect :: struct {
	start: vec2,
	size:  vec2,
}

Texture_Vertex :: struct {
	pos:   vec2,
	uv:    vec2,
	color: vec4,
}

@(private)
Texture_Command :: struct {
	view:   sg.View,
	layer:  int,
	sort_z: f32,
	seq:    int,
	first:  int,
	count:  int,
}

@(private)
push_texture_command :: proc(ctx: ^Context, view: sg.View, sort_z: f32, first: int) {
	append(&ctx.texture_commands, Texture_Command{
		view   = view,
		layer  = ctx.texture_layer,
		sort_z = sort_z,
		seq    = len(ctx.texture_commands),
		first  = first,
		count  = len(ctx.texture_vertices) - first,
	})
}

load_texture :: proc(ctx: ^Context, img: ^image.Image) -> Texture {
	return upload_texture(auto_cast img.width, auto_cast img.height, raw_data(img.pixels))
}

Texture_Origin :: enum {
        Top_Center,
        Top_Left,
        Bottom_Left,
        Bottom_Center,
        Center,
        Center_Left,
}

origin_anchor :: proc(origin: Texture_Origin, size: vec2) -> (anchor: vec2) {
        #partial switch origin {
        case .Top_Left:      anchor = {0, 0}
        case .Top_Center:    anchor = {size.x / 2, 0}
        case .Center_Left:   anchor = {0, size.y / 2}
        case .Bottom_Left:   anchor = {0, size.y}
        case .Bottom_Center: anchor = {size.x / 2, size.y}
        case .Center:        anchor = {size.x / 2, size.y / 2}
        }
        return
}

@(private)
rotate_around :: proc(p, pivot: vec2, cos_r, sin_r: f32) -> vec2 {
	d := p - pivot
	return pivot + vec2{cos_r * d.x - sin_r * d.y, sin_r * d.x + cos_r * d.y}
}

draw_texture :: proc {
	draw_texture_basic,
	draw_texture_origin_vec,
	draw_texture_ex,
}

// rotation is in degrees, positive = clockwise on screen (same sense as Camera_2D.rotation)
draw_texture_origin_vec :: proc(ctx: ^Context, texture: Texture, start: vec2, origin: vec2, size: f32 = 1, tint: Color = WHITE, sort_z: f32 = 0, rotation: f32 = 0) {
        w := f32(texture.width) * size
        h := f32(texture.height) * size

	anchor := origin * size
        draw_texture_ex(ctx, texture, {start = start - anchor, size = {w, h}}, {}, tint, sort_z, rotation, anchor)
}

// rotation is in degrees, positive = clockwise on screen (same sense as Camera_2D.rotation)
draw_texture_basic :: proc(ctx: ^Context, texture: Texture, start: vec2, origin: Texture_Origin = .Top_Left, size: f32 = 1, tint: Color = WHITE, sort_z: f32 = 0, rotation: f32 = 0) {
        w := f32(texture.width) * size
        h := f32(texture.height) * size

        anchor := origin_anchor(origin, {w, h})

        // rotate around the anchor point, which stays at `start`
        draw_texture_ex(ctx, texture, {start = start - anchor, size = {w, h}}, {}, tint, sort_z, rotation, anchor)
}

draw_texture_ex :: proc(ctx: ^Context, texture: Texture, dst: Rect, src: Rect = {}, tint: Color = WHITE, sort_z: f32 = 0, rotation: f32 = 0, origin: vec2 = {}) {
	source := src
	if source == {} {
		source = {start = {}, size = {f32(texture.width), f32(texture.height)}}
	}

	tw := f32(texture.width)
	th := f32(texture.height)
	u0 := source.start.x / tw
	v0 := source.start.y / th
	u1 := (source.start.x + source.size.x) / tw
	v1 := (source.start.y + source.size.y) / th

	w := dst.size.x
	h := dst.size.y
	cos_r := math.cos(rotation * math.RAD_PER_DEG)
	sin_r := math.sin(rotation * math.RAD_PER_DEG)

	// corners rotated around the pivot (origin, in dst-local pixels, like raylib's DrawTexturePro)
	p0 := dst.start + rotate_around({0, 0}, origin, cos_r, sin_r)
	p1 := dst.start + rotate_around({w, 0}, origin, cos_r, sin_r)
	p2 := dst.start + rotate_around({w, h}, origin, cos_r, sin_r)
	p3 := dst.start + rotate_around({0, h}, origin, cos_r, sin_r)

	// like raylib, the current 2D camera transforms vertices right away (on submit)
	cam := ctx.current_cam_2d.? or_else default_camera_2d()
	model := camera_2d_model(cam)
	tl := model * vec4{p0.x, p0.y, 0, 1}
	tr := model * vec4{p1.x, p1.y, 0, 1}
	br := model * vec4{p2.x, p2.y, 0, 1}
	bl := model * vec4{p3.x, p3.y, 0, 1}

	if ctx.debug_2d {
		dc := color_to_vec4(ctx.debug_2d_color)
		debug2d_segment(ctx, tl, tr, dc)
		debug2d_segment(ctx, tr, br, dc)
		debug2d_segment(ctx, br, bl, dc)
		debug2d_segment(ctx, bl, tl, dc)
		debug2d_segment(ctx, tl, br, dc) // the split between the two triangles
	}

	c := color_to_vec4(tint)
	first := len(ctx.texture_vertices)

	quad := [6]Texture_Vertex{
		{{tl.x, tl.y}, {u0, v0}, c},
		{{tr.x, tr.y}, {u1, v0}, c},
		{{br.x, br.y}, {u1, v1}, c},
		{{tl.x, tl.y}, {u0, v0}, c},
		{{br.x, br.y}, {u1, v1}, c},
		{{bl.x, bl.y}, {u0, v1}, c},
	}
	append(&ctx.texture_vertices, ..quad[:])
	push_texture_command(ctx, texture.view, sort_z, first)
}

@(private)
default_camera_2d :: proc() -> Camera_2D {
	return {offset = {}, target = {}, rotation = 0, zoom = 1}
}

world_to_screen :: proc(cam: Camera_2D, world: vec2) -> vec2 {
	model := camera_2d_model(cam)
	p := model * vec4{world.x, world.y, 0, 1}
	return {p.x, p.y}
}

// same as raylib's GetCameraMatrix2D: screen = offset + zoom * R(rotation) * (pos - target)
@(private)
camera_2d_model :: proc(cam: Camera_2D) -> mat4 {
	zoom := cam.zoom
	if zoom == 0 do zoom = 1

	model := linalg.matrix4_translate(vec3{-cam.offset.x, -cam.offset.y, 0})
	model = model * linalg.matrix4_scale(vec3{zoom, zoom, 1})
	model = model * linalg.matrix4_rotate(cam.rotation * math.RAD_PER_DEG, vec3{0, 0, 1})
	model = model * linalg.matrix4_translate(vec3{-cam.target.x, -cam.target.y, 0})
	return model
}

@(private)
screen_ortho :: proc() -> mat4 {
	w := sapp.widthf()
	h := sapp.heightf()
	return linalg.matrix_ortho3d(0, w, h, 0, -1, 1)
}

@(private)
flush_textures :: proc(ctx: ^Context) {
	if len(ctx.texture_commands) == 0 do return

	slice.sort_by(ctx.texture_commands[:], proc(a, b: Texture_Command) -> bool {
		if a.layer != b.layer do return a.layer < b.layer
		if a.sort_z != b.sort_z do return a.sort_z < b.sort_z
		return a.seq < b.seq
	})

	clear(&ctx.texture_sorted_vertices)
	for cmd in ctx.texture_commands {
		if cmd.count > 0 {
			append(&ctx.texture_sorted_vertices, ..ctx.texture_vertices[cmd.first:cmd.first + cmd.count])
		}
	}

	bytes_needed := len(ctx.texture_sorted_vertices) * size_of(Texture_Vertex)
	// a write_transient buffer can only be filled once per frame before it is bound;
	// for another flush in the same frame start from a fresh buffer
	if ctx.texture_flushed {
		sg.destroy_buffer(ctx.texture_buf)
		ctx.texture_buf = {}
		ctx.texture_buf_len = 0
		ctx.texture_flushed = false
	}
	if bytes_needed > ctx.texture_buf_len {
		if ctx.texture_buf_len > 0 do sg.destroy_buffer(ctx.texture_buf)
		ctx.texture_buf = sg.make_buffer({
			usage = {write_transient = true},
			size  = c.size_t(bytes_needed),
		})
		ctx.texture_buf_len = bytes_needed
	}

	sg.write_buffer_transient({
		dst = {buffer = ctx.texture_buf},
		src = {data = {ptr = raw_data(ctx.texture_sorted_vertices), size = c.size_t(bytes_needed)}},
	})

	params := shaders.Texture_Vs_Params{
		view_proj = transmute([16]f32)screen_ortho(),
	}
	sg.apply_pipeline(ctx.texture_pipeline)
	sg.apply_uniforms(shaders.UB_texture_vs_params, range(&params))

	vertex_first := 0
	i := 0
	for i < len(ctx.texture_commands) {
		view := ctx.texture_commands[i].view
		count := 0
		for i < len(ctx.texture_commands) && ctx.texture_commands[i].view == view {
			count += ctx.texture_commands[i].count
			i += 1
		}
		sg.apply_bindings({
			vertex_buffers = {0 = ctx.texture_buf},
			views          = {0 = view},
			samplers       = {0 = ctx.sampler},
		})
		sg.draw(vertex_first, count, 1)
		vertex_first += count
	}

	clear(&ctx.texture_vertices)
	clear(&ctx.texture_commands)
	ctx.texture_flushed = true
}

begin_debug_2d :: proc(ctx: ^Context, color: Color = WHITE) {
	ctx.debug_2d = true
	ctx.debug_2d_color = color
}

end_debug_2d :: proc(ctx: ^Context) {
	ctx.debug_2d = false
}

draw_circle :: proc(ctx: ^Context, pos: vec2, radius: f32, color: Color, sort_z: f32 = 0) {
	SEGMENTS :: 32
	if radius <= 0 do return

	cam := ctx.current_cam_2d.? or_else default_camera_2d()
	model := camera_2d_model(cam)
	c := color_to_vec4(color)
	uv := vec2{0.5, 0.5} // center texel of the 1x1 white texture
	view := ctx.white_texture.view

	first := len(ctx.texture_vertices)
	center := model * vec4{pos.x, pos.y, 0, 1}
	for i in 0..<SEGMENTS {
		a0 := 2 * math.PI * f32(i) / SEGMENTS
		a1 := 2 * math.PI * f32(i + 1) / SEGMENTS
		p0 := pos + vec2{math.cos(a0), math.sin(a0)} * radius
		p1 := pos + vec2{math.cos(a1), math.sin(a1)} * radius
		w0 := model * vec4{p0.x, p0.y, 0, 1}
		w1 := model * vec4{p1.x, p1.y, 0, 1}

		append(&ctx.texture_vertices,
			Texture_Vertex{{center.x, center.y}, uv, c},
			Texture_Vertex{{w0.x, w0.y}, uv, c},
			Texture_Vertex{{w1.x, w1.y}, uv, c},
		)
	}
	push_texture_command(ctx, view, sort_z, first)
}

draw_rect :: proc(ctx: ^Context, start, size: vec2, color: Color, origin: Texture_Origin = .Top_Left, sort_z: f32 = 0) {
	if size.x <= 0 || size.y <= 0 do return

	cam := ctx.current_cam_2d.? or_else default_camera_2d()
	model := camera_2d_model(cam)
	c := color_to_vec4(color)
	uv := vec2{0.5, 0.5} // center texel of the 1x1 white texture
	view := ctx.white_texture.view

	anchor := origin_anchor(origin, size)
	x0 := start.x - anchor.x
	y0 := start.y - anchor.y
	x1 := x0 + size.x
	y1 := y0 + size.y
	tl := model * vec4{x0, y0, 0, 1}
	tr := model * vec4{x1, y0, 0, 1}
	br := model * vec4{x1, y1, 0, 1}
	bl := model * vec4{x0, y1, 0, 1}

	first := len(ctx.texture_vertices)
	append(&ctx.texture_vertices,
		Texture_Vertex{{tl.x, tl.y}, uv, c},
		Texture_Vertex{{tr.x, tr.y}, uv, c},
		Texture_Vertex{{br.x, br.y}, uv, c},
		Texture_Vertex{{tl.x, tl.y}, uv, c},
		Texture_Vertex{{br.x, br.y}, uv, c},
		Texture_Vertex{{bl.x, bl.y}, uv, c},
	)
	push_texture_command(ctx, view, sort_z, first)
}

draw_line_2d :: proc(ctx: ^Context, start, end: vec2, color: Color) {
	cam := ctx.current_cam_2d.? or_else default_camera_2d()
	model := camera_2d_model(cam)
	a := model * vec4{start.x, start.y, 0, 1}
	b := model * vec4{end.x, end.y, 0, 1}
	debug2d_segment(ctx, a, b, color_to_vec4(color))
}

@(private)
debug2d_segment :: proc(ctx: ^Context, a, b: vec4, color: vec4) {
	append(&ctx.debug2d_vertices, Line_Vertex{pos = {a.x, a.y, 0}, color = color})
	append(&ctx.debug2d_vertices, Line_Vertex{pos = {b.x, b.y, 0}, color = color})
}

@(private)
flush_debug_2d :: proc(ctx: ^Context) {
	if len(ctx.debug2d_vertices) == 0 do return

	vertex_count := len(ctx.debug2d_vertices)
	bytes_needed := vertex_count * size_of(Line_Vertex)
	if ctx.debug2d_flushed {
		sg.destroy_buffer(ctx.debug2d_buf)
		ctx.debug2d_buf = {}
		ctx.debug2d_buf_len = 0
		ctx.debug2d_flushed = false
	}
	if bytes_needed > ctx.debug2d_buf_len {
		if ctx.debug2d_buf_len > 0 do sg.destroy_buffer(ctx.debug2d_buf)
		ctx.debug2d_buf = sg.make_buffer({
			usage = {write_transient = true},
			size  = c.size_t(bytes_needed),
		})
		ctx.debug2d_buf_len = bytes_needed
	}

	sg.write_buffer_transient({
		dst = {buffer = ctx.debug2d_buf},
		src = {data = {ptr = raw_data(ctx.debug2d_vertices), size = c.size_t(bytes_needed)}},
	})
	clear(&ctx.debug2d_vertices)

	params := shaders.Line_Vs_Params{
		view_proj = transmute([16]f32)screen_ortho(),
	}
	sg.apply_pipeline(ctx.line_pipeline)
	sg.apply_bindings({vertex_buffers = {0 = ctx.debug2d_buf}})
	sg.apply_uniforms(shaders.UB_line_vs_params, range(&params))
	sg.draw(0, vertex_count, 1)
	ctx.debug2d_flushed = true
}
