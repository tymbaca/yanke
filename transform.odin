#+vet explicit-allocators
package yanke

import "core:math/linalg"

Transform :: struct {
        pos: vec3,
        rot: quaternion128,
}

transform_to_matrix :: proc(t: Transform) -> mat4 {
        rot := linalg.matrix4_from_quaternion(t.rot)
        pos := linalg.matrix4_translate(t.pos)

        return pos * rot
}
