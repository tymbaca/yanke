#+vet explicit-allocators
package yanke

import "base:runtime"
import sapp "sokol/sokol/app"
import sg "sokol/sokol/gfx"
import sglue "sokol/sokol/glue"
import slog "sokol/sokol/log"

import imgui "imgui"
import simgui "sokol/sokol/imgui"

import "shaders"

run :: proc(
	ctx: ^Context,
	userdata: $T,
        window_desc: Window_Desc,
	init: proc(_: ^Context, _: T),
	loop: proc(_: ^Context, _: T),
        allocator: runtime.Allocator,
) {
        ctx.allocator = allocator
	data := User_Data(T) {
		runtime_ctx = context,
		ctx         = ctx,
		userdata    = userdata,
                init        = init,
		loop        = loop,
	}

	sapp.run({
		init_userdata_cb    = init_cb(T),
		frame_userdata_cb   = frame_cb(T),
		cleanup_userdata_cb = cleanup_cb(T),
		event_userdata_cb   = on_event(T),
		window_title        = window_desc.title,
		width               = window_desc.width,
		height              = window_desc.height,
		user_data           = &data,
	})
}

quit :: proc(ctx: ^Context) {
        sapp.request_quit()
}

delta_seconds :: proc(ctx: ^Context) -> f64 {
        return sapp.frame_duration_unfiltered()
}

frame_count :: proc(ctx: ^Context) -> u64 {
        return sapp.frame_count()
}

@(private)
User_Data :: struct($T: typeid) {
	runtime_ctx: runtime.Context,
	ctx:         ^Context,
	userdata:    T,
	init:        proc(ctx: ^Context, userdata: T),
	loop:        proc(ctx: ^Context, userdata: T),
}

@(private)
init_cb :: proc($T: typeid) -> proc "c" (_: rawptr) {
	return proc "c" (ud_raw: rawptr) {
                ud := (^User_Data(T))(ud_raw)
                context = ud.runtime_ctx

                sg.setup({environment = sglue.environment(), logger = {func = slog.func}})

                ud.ctx.model_pipeline = sg.make_pipeline({
                        shader = sg.make_shader(shaders.model_shader_desc(sg.query_backend())),
                        layout = {
                                attrs = {
                                        shaders.ATTR_model_pos = {format = .FLOAT3},
                                        shaders.ATTR_model_normal = {format = .FLOAT3},
                                        shaders.ATTR_model_uv = {format = .FLOAT2},
                                },
                        },
                        index_type = .UINT32,
                        cull_mode = .NONE,
                        depth = {compare = .LESS_EQUAL, write_enabled = true},
                })

                ud.ctx.line_pipeline = sg.make_pipeline({
                        shader = sg.make_shader(shaders.line_shader_desc(sg.query_backend())),
                        layout = {
                                attrs = {
                                        shaders.ATTR_line_pos = {format = .FLOAT3},
                                        shaders.ATTR_line_color = {format = .FLOAT4},
                                },
                        },
                        primitive_type = .LINES,
                        depth = {compare = .LESS_EQUAL, write_enabled = true},
                })

                ud.ctx.texture_pipeline = sg.make_pipeline({
                        shader = sg.make_shader(shaders.texture_shader_desc(sg.query_backend())),
                        layout = {
                                attrs = {
                                        shaders.ATTR_texture_pos = {format = .FLOAT2},
                                        shaders.ATTR_texture_uv = {format = .FLOAT2},
                                        shaders.ATTR_texture_color = {format = .FLOAT4},
                                },
                        },
                        cull_mode = .NONE,
                        colors = {
                                0 = {
                                        blend = {
                                                enabled = true,
                                                src_factor_rgb = .SRC_ALPHA,
                                                dst_factor_rgb = .ONE_MINUS_SRC_ALPHA,
                                                src_factor_alpha = .ONE,
                                                dst_factor_alpha = .ONE_MINUS_SRC_ALPHA,
                                                op_rgb = .ADD,
                                                op_alpha = .ADD,
                                        },
                                },
                        },
                })

                ud.ctx.sampler = sg.make_sampler({})
                ud.ctx.white_texture = make_white_texture()

                for v, i in ud.ctx.keys_up {
                        ud.ctx.keys_up[i] = {true, 0}
                }

                ud.ctx.line_vertices = make([dynamic]Line_Vertex, ud.ctx.allocator)
                ud.ctx.line_batches = make([dynamic]Line_Batch, ud.ctx.allocator)
                ud.ctx.model_commands = make([dynamic]Model_Command, ud.ctx.allocator)
                ud.ctx.debug2d_vertices = make([dynamic]Line_Vertex, ud.ctx.allocator)
                ud.ctx.texture_vertices = make([dynamic]Texture_Vertex, ud.ctx.allocator)
                ud.ctx.texture_sorted_vertices = make([dynamic]Texture_Vertex, ud.ctx.allocator)
                ud.ctx.texture_commands = make([dynamic]Texture_Command, ud.ctx.allocator)

                ud.init(ud.ctx, ud.userdata)
                simgui.setup({})

                io := imgui.GetIO()
                io.ConfigFlags |= {.DockingEnable}
        }
}

@(private)
cleanup_cb :: proc($T: typeid) -> proc "c" (_: rawptr) {
	return proc "c" (ud_raw: rawptr) {
                ud := (^User_Data(T))(ud_raw)
                context = ud.runtime_ctx

                simgui.shutdown()
                delete(ud.ctx.line_vertices)
                delete(ud.ctx.line_batches)
                delete(ud.ctx.model_commands)
                delete(ud.ctx.debug2d_vertices)
                delete(ud.ctx.texture_vertices)
                delete(ud.ctx.texture_sorted_vertices)
                delete(ud.ctx.texture_commands)
        }
}

@(private)
frame_cb :: proc($T: typeid) -> proc "c" (_: rawptr) {
	return proc "c" (ud_raw: rawptr) {
                ud := (^User_Data(T))(ud_raw)
                context = ud.runtime_ctx

                ud.ctx.pass_started = false
                ud.ctx.clear_color = BLACK
                ud.ctx.texture_layer = 0
                ud.ctx.current_cam = nil
                ud.ctx.current_cam_2d = nil
                ud.ctx.debug_2d = false
                ud.ctx.debug_2d_color = WHITE

                simgui.new_frame({
                        width = sapp.width(),
                        height = sapp.height(),
                        delta_time = sapp.frame_duration(),
                        dpi_scale = sapp.dpi_scale(),
                })

                ud.loop(ud.ctx, ud.userdata)
                present_frame(ud.ctx)
                ud.ctx.mouse_delta = {}
                ud.ctx.mouse_scroll = {}
        }
}

@(private)
on_event :: proc($T: typeid) -> proc "c" (ev: ^sapp.Event, ud_raw: rawptr) {
	return proc "c" (ev: ^sapp.Event, ud_raw: rawptr) {
                ud := (^User_Data(T))(ud_raw)
                context = ud.runtime_ctx

                if ev != nil {
                        simgui.handle_event(ev^)
                }

                current_frame := sapp.frame_count()

                #partial switch ev.type {
                case .KEY_DOWN:
                        if !ev.key_repeat {
                                ud.ctx.keys_down[Keycode(ev.key_code)] = {true, current_frame}
                        }
                        ud.ctx.keys_up[Keycode(ev.key_code)].on = false
                case .KEY_UP:
                        ud.ctx.keys_up[Keycode(ev.key_code)] = {true, current_frame}
                        ud.ctx.keys_down[Keycode(ev.key_code)].on = false
                case .MOUSE_MOVE:
                        ud.ctx.mouse_delta += {ev.mouse_dx, ev.mouse_dy}
                        ud.ctx.mouse_absolute = {ev.mouse_x, ev.mouse_y}
                case .MOUSE_DOWN:
                        if !ev.key_repeat {
                                ud.ctx.mouse_down[Mouse_Button(ev.mouse_button)] = {true, current_frame}
                        }
                        ud.ctx.mouse_up[Mouse_Button(ev.mouse_button)].on = false
                case .MOUSE_UP:
                        ud.ctx.mouse_up[Mouse_Button(ev.mouse_button)] = {true, current_frame}
                        ud.ctx.mouse_down[Mouse_Button(ev.mouse_button)].on = false
                case .MOUSE_SCROLL:
                        ud.ctx.mouse_scroll.x += ev.scroll_x
                        ud.ctx.mouse_scroll.y += ev.scroll_y
                }
        }
}
