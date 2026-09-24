(* 
`Obj.magic`: arbitrary type casts

The `Obj` module exposes the runtime's view of values. The one function that
matters here is:

    val Obj.magic : 'a -> 'b

It takes a value of any type `'a` and returns the same bytes claiming any type 
`'b`. The type system is simply fooled. If the representations of `'a` and `'b`
coincide, the result behaves; if they do not, the result is a value whose bytes
do not correspond to any valid `'b` and operations on it read out of bounds, 
follow garbage pointers, and crash the runtime.
*)

let x : int = 42
let l : int list = Obj.magic x
let _ = List.hd l   (* segfault, garbage read, or random data *)
(*=> 
warning: ocaml crashed, killed by SIGSEGV. *)

(* 
The immediate `42` is not a pointer to a cons cell, but `List.hd` dereferences
it as one. The _runtime invariant_ the GC relies on (every pointer points at a
valid block with a valid header) has been broken, silently, by one line.

Why does this exist?
--------------------

Two historical reasons. 

_Low-level FFI helpers_: before the FFI grew its current type-safe surface, some 
C interfaces manipulated values at the byte level, and `Obj` was the lower layer. 

_GADT emulation_: before OCaml gained GADTs (in 2012), heterogeneous collections
were faked by type-erasing through `Obj.magic` and recovering the type at the
use site. Modern OCaml uses GADTs or first-class modules for the same patterns.

A few legitimate uses remain in high-performance library and runtime code; 
application code should never need it.
*)
