FFI: calling into C
===================

OCaml's foreign function interface binds an OCaml name to a C symbol with the
`external` keyword:

```ocaml
external my_c_function : int -> int -> int = "caml_my_c_function"
```

The compiler emits the call and _trusts_ the C side to follow the runtime's
conventions; it cannot check that the C code obeys them. This is the single
largest unsafe surface in real OCaml programs: every binding to a database
client, a codec, or a crypto library is FFI. The C side is C: all C-style UB is
in play there.

One specific hazard: The GC may _move_ OCaml values during collection, so a C
function holding a pointer to an OCaml value across an allocation point must
_register_ it with the runtime (the `CAMLparam` / `CAMLlocal` macros), or the
GC leaves it dangling. A forgotten registration is a use-after-free no OCaml-side
discipline can prevent. This is why production code keeps the C surface small:
thin stubs, safe OCaml wrappers over them, and tools like `ctypes` that generate
the glue. 
