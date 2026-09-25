The big picture
===============

The module in one sentence:

_OCaml's safety is not magic; it is GC + types + exhaustive matching + bounds-
checked stdlib, applied consistently._

- Bounds checks: mandatory.
- GC: lifetimes are not the programmer's job.
- Types: the value is what the type says, in the safe fragment.
- Exhaustive matching: cases are handled.

The pieces are individually unremarkable. The OCaml story is that they are 
applied _consistently_: no escape hatch on the hot path, no unchecked-array
option for performance.
