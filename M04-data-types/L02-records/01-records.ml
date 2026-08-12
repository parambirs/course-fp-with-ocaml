(* 
A record is a bundle, like a tuple, but with each component identified by _name_
instead of position. A record in OCaml plays the same role that a `struct` plays
in C. The syntax is similar in spirit. The semantics differ in two ways:
- records are _immutable by default_, and
- they are _structurally compared_.
*)

(* 
Unlike tuples, records require a _type declaration_ before you can construct
one.
*)
type point = { x : float; y : float }
(*=> type point = { x : float; y : float; } *)

let origin = { x = 0.0; y = 0.0 }
(*=> val origin : point = {x = 0.; y = 0.} *)

let p = { x = 3.0; y = 4.0 }
(* val p : point = {x = 3.; y = 4.} *)

(* 
The order of fields in an expression literal is irrelevant. `{ x = 3.0; y = 4.0 }`
and `{ y = 4.0; x = 3.0 }` are the same value. The type declaration gives the
_canonical_ order; the compiler does not care how you list them when constructing.

OCaml's records are _nominally_ typed; two record types with the same fields are
not interchangeable. If you declare `type a = { x : int }` and `type b = { x : int }`,
then an `a` value cannot be passed where a `b` is expected, even though they have
the same shape. This is the opposite of TypeScript's structural object types, and
it is a deliberate choice to make types more meaningful identifiers.
*)
