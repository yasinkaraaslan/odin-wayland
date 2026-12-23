#+build linux
package wayland
import "core:c"

generic_c_call :: proc "c" ()
dispatcher_func_t :: proc "c" (impl: rawptr, target: rawptr, opcode: u32, msg: ^message, args: [^]argument) -> i32
fixed_t :: i32
event_queue :: struct {}
proxy :: struct {}
argument :: struct #raw_union {
   i: i32,
   u: u32,
   f: fixed_t,
   s: cstring,
   o: rawptr,
   n: u32,
   a: ^array,
   h: i32,
}
message :: struct {
   name: cstring,
   signature: cstring,
   types: [^]^interface,
}
interface :: struct {
   name: cstring,
   version: i32,
   method_count: i32,
   methods: [^]message,
   event_count: i32,
   events: [^]message,
}
array :: struct {
   size: c.size_t,
   alloc: c.size_t,
   data: rawptr,
}
