# Signatures in .mli files

In a real OCaml project, the convention is to put the implementation in `foo.ml`
and the interface in `foo.mli`. 

The compiler enforces that `foo.ml` matches `foo.mli` exactly as if you had written
`module Foo : <contents of foo.mli> = struct <contents of foo.ml> end`. Code in 
other modules sees only what `counter.mli` lists.

```ocaml
(* counter.mli *)
val next : unit -> int
val reset : unit -> unit

(* counter.ml *)
let n = ref 0
let next () = incr n; !n
let reset () = n := 0
```

Two benefits over inline signatures: the interface lives in its own file, which
is good for documentation and for readers, and the compiler checks the match at
every build.
