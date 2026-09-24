OCaml's unsafe surface, in one slide
====================================

Feature               What it lets you do     Audit story
-------               -------------------     -----------
`Obj.magic`           Arbitrary type cast     Grep; should be empty in app code
`Marshal.from_string` Read bytes as any type  Grep; ban at boundaries
`external` (FFI)      Call C                  Concentrate in small stubs
Races across domains  Weakly-defined reads    See the data-race lecture

Everything else is safe by construction.

The contrast with C is the whole point. In C, _every_ pointer operation, _every_
memcpy, _every_ uninitialised local is a potential bug, with no safe fragment to
retreat to. OCaml's unsafe fragment is a small, named, syntactically loud subset;
the rest is safe.
