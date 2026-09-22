Sketch of the runtime
=====================

Tagged pointers
---------------

The runtime represents every value uniformly as a single machine word. Some 
words are _immediate_ values (small integers, booleans, `()`); others are
_pointers_ to heap-allocated blocks. The runtime must tell these apart at every
step: the GC has to know which words to follow, and primitives have to know how
to interpret each operand.

The trick is to use the low bit of every word as a _tag_: immediates set it to
`1`, pointers to `0`. Heap blocks are always allocated at word-aligned addresses,
so a pointer's low bit is naturally zero, free to use as a tag. One bit test
distinguishes an immediate from a pointer. This choice costs OCaml the 63rd bit
of integer range; the benefit is a uniform representation, a simple GC, and the
categorical absence of the "is this word a pointer?" ambiguity that makes C-level
memory analysis to painful.

The 63-bit figure is a fact about the native compiler on 64-bit hardware, not
about the language. On 32-bit native targets the same trick gives a 31-bit `int`:
one word, one tag bit. And a backend that does not need the trick can decline it:
`js_of_ocaml`, the compiler that turns OCaml into JavaScript, represents `int`
as a plain 32-bit JavaScript integer with no tag bit at all, because JavaScript
values already carry their own type information.

```ocaml
let _ = Sys.word_size;;
(*=> - : int = 64 *)
let _ = Sys.int_size;;
(*=> - : int = 63 *)
```

Immediate: the int 42

    +------------------------------+
    |     63-bit value = 42    | 1 |    low bit 1: it IS the value
    +------------------------------+

Pointer: a boxed value

    +------------------------------+
    | address of a heap block  | 1 |    low bit 0: follow it
    +------------------------------+

Block headers
-------------

Every heap-allocated block has a small _header_ word in front of it, encoding
the block's size (how many words follow), its _tag_ (what kind of content:
tuple-like, string-like, closure, ...), and the GC colour used during a sweep.
The header is invisible to the surface programmer. 

    +------------+---------+---------+---------+
    |   header   | field 0 | field 1 | field w |
    +------------+---------+---------+---------+
                 ^
                 |
                 +---- the pointer

This is why `Array.length` and bounds checks are O(1) with no extra storage: the 
size is in the header.
