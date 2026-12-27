#+vet explicit-allocators
package yanke

import "core:c"
import stbi "vendor:stb/image"
import "core:log"
import "base:runtime"
import "lib:gltf2"
import "shaders"
import sg "lib:sokol/sokol/gfx"
import sapp "lib:sokol/sokol/app"

Model :: struct {
	vertex_buffer:      sg.Buffer,
	index_buffer:       sg.Buffer,
	index_count:  u64,
	texture_image:      sg.Image,
	texture_view:       sg.View,
}

Vertex :: struct {
        pos: vec3,
        normal: vec3,
        uv: vec2,
}

load_model :: proc(r: ^Context, data: ^gltf2.Data, allocator: runtime.Allocator) -> (model: Model) {
        prim := data.meshes[0].primitives[0]
        pos_index := prim.attributes["POSITION"]
        norm_index := prim.attributes["NORMAL"]
        uv_index := prim.attributes["TEXCOORD_0"]
        idx_index := prim.indices.?

        positions := gltf2.buffer_slice(data, pos_index).([][3]f32)
        normals := gltf2.buffer_slice(data, norm_index).([][3]f32)
        uvs := gltf2.buffer_slice(data, uv_index).([][2]f32)
        indices_buf := gltf2.buffer_slice(data, idx_index)

        vertecies := make([]Vertex, len(positions), allocator)
        defer delete(vertecies, allocator)
        
        for pos, i in positions {
                vertecies[i] = {
                        pos = pos,
                        normal = normals[i],
                        uv = uvs[i],
                }
        }

        indexes := make([]u16, data.accessors[idx_index].count, context.allocator)
        defer delete(indexes, allocator)

	#partial switch idx in indices_buf {
	case []u16: 
                copy(indexes, idx)
	case []u32: 
                for v, i in idx do indexes[i] = u16(v)
	case []u8:  
                for v, i in idx do indexes[i] = u16(v)
	case:
		log.fatal("load_model: unsupported index format", idx)
		return
	}

        model.vertex_buffer = sg.make_buffer({
                data = {ptr = raw_data(vertecies), size = len(vertecies) * size_of(Vertex)},
        })
        model.index_buffer = sg.make_buffer({
                usage = {index_buffer = true},
                data = {ptr = raw_data(indexes), size = len(indexes) * size_of(u16)},
        })
        model.index_count = auto_cast len(indexes)

        encoded_texture, ok := base_color_image(data, prim)
        assert(ok)

        x, y: c.int
        decoded_texture := stbi.load_from_memory(raw_data(encoded_texture), auto_cast len(encoded_texture), &x, &y, nil, 4)
        defer stbi.image_free(decoded_texture)

        model.texture_image = sg.make_image({
                width = x,
                height = y,
                data = {ptr = decoded_texture, size = auto_cast x * auto_cast y * 4},
        })

        model.texture_view = sg.make_view({
                texture = {image = model.texture_image},
        })

        return model
}

draw_model :: proc(r: ^Context, cam: Camera, model: Model, trans: Transform) {
	sg.apply_pipeline(r.model_pipeline)
	sg.apply_bindings({
                vertex_buffers = {0 = model.vertex_buffer},
                index_buffer = model.index_buffer,
                views = {0 = model.texture_view},
                samplers = {0 = r.sampler},
        })

        aspect := sapp.widthf() / sapp.heightf()
        camera_matrix := camera_to_matrix(cam, aspect)
        trans_matrix := transform_to_matrix(trans)

        vs_params := shaders.Vs_Params{
                view_proj = transmute([16]f32)(camera_matrix),
                model = transmute([16]f32)(trans_matrix),
        }
	sg.apply_uniforms(shaders.UB_vs_params, range(&vs_params))

	sg.draw(0, auto_cast model.index_count, 1)
}

range :: proc(v: ^$T) -> sg.Range {
        return {ptr = v, size = size_of(T)}
}

@(private)
base_color_image :: proc(data: ^gltf2.Data, prim: gltf2.Mesh_Primitive) -> (encoded: []byte, ok: bool) {
	mat := prim.material.? or_return
	mr  := data.materials[mat].metallic_roughness.? or_return
	ti  := mr.base_color_texture.? or_return
	src := data.textures[ti.index].source.? or_return
	bv  := data.buffer_views[data.images[src].buffer_view.? or_return]
	bin := data.buffers[bv.buffer].uri.([]byte)
	return bin[bv.byte_offset : bv.byte_offset + bv.byte_length], true
}
