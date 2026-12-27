#+vet explicit-allocators
package yanke

import "core:image"
import "core:io"
import sg "sokol/sokol/gfx"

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

load_texture :: proc(ctx: ^Context, img: image.Image) -> Texture {
	return upload_texture(auto_cast img.width, auto_cast img.height, raw_data(img.pixels))
}

draw_texture :: proc(ctx: ^Context, texture: Texture, dst: Rect, src: Rect = {}, tint: Color = WHITE) {
	src := src
	if src == {} {
		src = {
			start = {},
			size  = {f32(texture.width), f32(texture.height)},
		}
	}

        // queue draw
}

flush_textures :: proc(ctx: ^Context, ) {
        if len(ctx.line_vertices) == 0 {
                return
        }

        assert(ctx.current_cam_2d != nil)
}
