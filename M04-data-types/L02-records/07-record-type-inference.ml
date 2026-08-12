(* 
The compiler figures out which record type a literal refers to by looking at the
field names.
*)
type point2 = { x : float; y : float }
type point3 = { x : float; y : float; z : float }

let p = { x = 1.0; y = 2.0 }
(*=> val p : point2 = {x = 1.; y = 2.} *)

(* 
OCaml prefers the _most recently declared_ matching type. Here, `point3` was
declared second, but `p` has only two fields, so `point3` cannot match. The
compiler falls back to `point2`, the next match, and `p` gets type `point2`.
*)

(* 
In practice this rarely surfaces. When it does come up, add a type annotation, 
and the ambiguity is resolved.
*)
let p : point2 = { x = 1.0; y = 2.0 }
(*=> val p : point2 = {x = 1.; y = 2.} *)

(* 
Records are _immutable by default_. OCaml does allow individual fields to be
opted into in-place mutation (with a `mutable` keyword in the type declaration
and a `<-` assignment operator, which are covered later in module 7).
*)
