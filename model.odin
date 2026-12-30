#+vet explicit-allocators
package yanke

import "base:runtime"
import "core:c"
import "core:log"
import "core:math/linalg"
import "gltf2"
import "shaders"
import sapp "sokol/sokol/app"
import sg "sokol/sokol/gfx"
import stbi "vendor:stb/image"

Vertex :: struct {
	pos:    vec3,
	normal: vec3,
	uv:     vec2,
}

Model_Part :: struct {
	vertex_buffer: sg.Buffer,
	index_buffer:  sg.Buffer,
	index_count:   int,
	texture:       Texture,
}

Model :: struct {
	parts: []Model_Part,
}

@(private)
Model_Command :: struct {
	model:     Model,
	view_proj: mat4,
	model_mat: mat4,
}

load_model :: proc(
	ctx: ^Context,
	data: ^gltf2.Data,
	allocator: runtime.Allocator,
) -> (
	model: Model,
) {
	instances := gltf_collect_mesh_instances(data, allocator)
	defer delete(instances)

	textures := make([]Texture, len(data.materials), allocator)
	defer delete(textures, allocator)

	parts := make([dynamic]Model_Part, allocator)
	for inst in instances {
		for prim in data.meshes[inst.mesh].primitives {
			if part, ok := gltf_load_primitive(data, prim, inst.world, textures, allocator); ok {
				append(&parts, part)
			}
		}
	}

	model.parts = parts[:]
	return
}

draw_model :: proc(ctx: ^Context, model: Model, trans: Transform) {
	if len(model.parts) == 0 do return
	assert(ctx.current_cam != nil)

	append(&ctx.model_commands, Model_Command{
		model     = model,
		view_proj = camera_to_matrix(ctx.current_cam.?, sapp.widthf() / sapp.heightf()),
		model_mat = transform_to_matrix(trans),
	})
}

@(private)
flush_models :: proc(ctx: ^Context) {
	if len(ctx.model_commands) == 0 do return

	sg.apply_pipeline(ctx.model_pipeline)
	for cmd in ctx.model_commands {
		vs_params := shaders.Vs_Params {
			view_proj = transmute([16]f32)cmd.view_proj,
			model     = transmute([16]f32)cmd.model_mat,
		}
		for part in cmd.model.parts {
			sg.apply_bindings(
				{
					vertex_buffers = {0 = part.vertex_buffer},
					index_buffer = part.index_buffer,
					views = {0 = part.texture.view},
					samplers = {0 = ctx.sampler},
				},
			)
			sg.apply_uniforms(shaders.UB_vs_params, range(&vs_params))
			sg.draw(0, part.index_count, 1)
		}
	}
	clear(&ctx.model_commands)
}

@(private)
range :: proc(v: ^$T) -> sg.Range {
	return {ptr = v, size = size_of(T)}
}

@(private)
Mesh_Instance :: struct {
	mesh:  u32,
	world: mat4,
}

@(private)
gltf_collect_mesh_instances :: proc(
	data: ^gltf2.Data,
	allocator: runtime.Allocator,
) -> (
	out: [dynamic]Mesh_Instance,
) {
	out = make([dynamic]Mesh_Instance, allocator)

	if len(data.scenes) > 0 {
		scene := data.scene.? or_else 0
		for root in data.scenes[scene].nodes {
			gltf_visit_node(data, root, linalg.MATRIX4F32_IDENTITY, &out)
		}
	} else {
		for node, i in data.nodes {
			if mesh, ok := node.mesh.?; ok {
				append(&out, Mesh_Instance{u32(mesh), linalg.MATRIX4F32_IDENTITY})
			}
		}
	}

	return out
}

@(private)
gltf_visit_node :: proc(
	data: ^gltf2.Data,
	node_i: u32,
	parent: mat4,
	out: ^[dynamic]Mesh_Instance,
) {
	node := &data.nodes[node_i]
	world := parent * gltf_node_local_matrix(node)

	if mesh, ok := node.mesh.?; ok {
		append(out, Mesh_Instance{u32(mesh), world})
	}

	for child in node.children {
		gltf_visit_node(data, child, world, out)
	}
}

@(private)
gltf_node_local_matrix :: proc(node: ^gltf2.Node) -> mat4 {
	// glTF: either "matrix" or TRS; gltf2 keeps both, defaulting to identity / (0,0,0,1) / 1
	if node.mat != linalg.MATRIX4F32_IDENTITY {
		return node.mat
	}
	t := linalg.matrix4_translate(node.translation)
	r := linalg.matrix4_from_quaternion(node.rotation)
	s := linalg.matrix4_scale(node.scale)
	return t * r * s
}

@(private)
gltf_accessor_raw :: proc(
	data: ^gltf2.Data,
	index: u32,
) -> (
	base: uintptr,
	count: int,
	stride: int,
) {
	acc := data.accessors[index]
	bv := data.buffer_views[acc.buffer_view.?]
	bin := data.buffers[bv.buffer].uri.([]byte)
	count = int(acc.count)
	stride = int(bv.byte_stride.? or_else u32(gltf_accessor_size(acc)))
	base = uintptr(raw_data(bin[int(bv.byte_offset) + int(acc.byte_offset):]))
	return
}

@(private)
gltf_accessor_size :: proc(acc: gltf2.Accessor) -> int {
	comps := 1
	#partial switch acc.type {
	case .Vector2:
		comps = 2
	case .Vector3:
		comps = 3
	case .Vector4:
		comps = 4
	case .Matrix2:
		comps = 4
	case .Matrix3:
		comps = 9
	case .Matrix4:
		comps = 16
	}
	csize := 4
	#partial switch acc.component_type {
	case .Byte, .Unsigned_Byte:
		csize = 1
	case .Short, .Unsigned_Short:
		csize = 2
	}
	return comps * csize
}

@(private)
read_indices :: proc(data: ^gltf2.Data, index: u32, out: []u32) {
	base, _, stride := gltf_accessor_raw(data, index)
	component := data.accessors[index].component_type
	for i in 0 ..< len(out) {
		p := base + uintptr(i * stride)
		#partial switch component {
		case .Unsigned_Int:
			out[i] = (^u32)(p)^
		case .Unsigned_Short:
			out[i] = u32((^u16)(p)^)
		case .Unsigned_Byte:
			out[i] = u32((^u8)(p)^)
		}
	}
}

@(private)
gltf_load_primitive :: proc(
	data: ^gltf2.Data,
	prim: gltf2.Mesh_Primitive,
	world: mat4,
	textures: []Texture,
	allocator: runtime.Allocator,
) -> (
	part: Model_Part,
	ok: bool,
) {
	pos_i, has_pos := prim.attributes["POSITION"]
	if !has_pos do return
	nrm_i, has_nrm := prim.attributes["NORMAL"]
	uv_i, has_uv := prim.attributes["TEXCOORD_0"]
	idx_i, has_idx := prim.indices.?

	vertex_count := int(data.accessors[pos_i].count)
	pos_base, _, pos_stride := gltf_accessor_raw(data, pos_i)
	nrm_base, _, nrm_stride := gltf_accessor_raw(data, nrm_i)
	uv_base, _, uv_stride := gltf_accessor_raw(data, uv_i)

	verts := make([]Vertex, vertex_count, allocator)
	defer delete(verts, allocator)
	for i in 0 ..< vertex_count {
		p := (^vec3)(pos_base + uintptr(i * pos_stride))^
		n := vec3{0, 1, 0}
		if has_nrm do n = (^vec3)(nrm_base + uintptr(i * nrm_stride))^
		uv := vec2{}
		if has_uv do uv = (^vec2)(uv_base + uintptr(i * uv_stride))^

		wp := world * vec4{p.x, p.y, p.z, 1}
		wn := world * vec4{n.x, n.y, n.z, 0}
		verts[i] = {
			pos    = vec3{wp.x, wp.y, wp.z},
			normal = linalg.normalize(vec3{wn.x, wn.y, wn.z}),
			uv     = uv,
		}
	}

	index_count := vertex_count
	if has_idx do index_count = int(data.accessors[idx_i].count)
	indices := make([]u32, index_count, allocator)
	defer delete(indices, allocator)
	if has_idx {
		read_indices(data, idx_i, indices)
	} else {
		for i in 0 ..< vertex_count do indices[i] = u32(i)
	}

	part.vertex_buffer = sg.make_buffer(
		{data = {ptr = raw_data(verts), size = c.size_t(len(verts) * size_of(Vertex))}},
	)
	part.index_buffer = sg.make_buffer(
		{
			usage = {index_buffer = true},
			data = {ptr = raw_data(indices), size = c.size_t(len(indices) * size_of(u32))},
		},
	)
	part.index_count = index_count

	part.texture = gltf_primitive_texture(data, prim, textures)
	ok = index_count > 0
	return
}

@(private)
gltf_primitive_texture :: proc(
	data: ^gltf2.Data,
	prim: gltf2.Mesh_Primitive,
	cache: []Texture,
) -> Texture {
	if mat_i, has_mat := prim.material.?; has_mat {
		if cache[mat_i] != {} do return cache[mat_i]
		if texture, ok := gltf_material_texture(data, mat_i); ok {
			cache[mat_i] = texture
			return texture
		}
	}
	return make_white_texture()
}

@(private)
gltf_material_texture :: proc(data: ^gltf2.Data, mat_i: u32) -> (texture: Texture, ok: bool) {
	mr := data.materials[mat_i].metallic_roughness.? or_return
	ti := mr.base_color_texture.? or_return
	src := data.textures[ti.index].source.? or_return
	bv := data.buffer_views[data.images[src].buffer_view.? or_return]
	bin := data.buffers[bv.buffer].uri.([]byte)
	encoded := bin[bv.byte_offset:bv.byte_offset + bv.byte_length]

	w, h: c.int
	pixels := stbi.load_from_memory(raw_data(encoded), c.int(len(encoded)), &w, &h, nil, 4)
	if pixels == nil {
		log.errorf("model texture: stb_image: %s", stbi.failure_reason())
		return
	}
	defer stbi.image_free(pixels)

	return upload_texture(w, h, pixels), true
}

@(private)
make_white_texture :: proc() -> Texture {
	white := [4]u8{255, 255, 255, 255}
	return upload_texture(1, 1, &white)
}

@(private)
upload_texture :: proc(w, h: c.int, pixels: rawptr) -> Texture {
	image := sg.make_image(
		{width = w, height = h, data = {ptr = pixels, size = c.size_t(w) * c.size_t(h) * 4}},
	)
	view := sg.make_view({texture = {image = image}})

	return {width = auto_cast w, height = auto_cast h, view = view, image = image}
}
