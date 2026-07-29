(* 
Underscore: "I don't care about the name"

The pattern `_` matches any value and discards it. You can use it in a `let`
binding when you want to evaluate something for its side effect (or to make the
toplevel print the result) but don't need to bind a name.
*)
let _ = print_endline "hi"
(*=> 
hi
- : unit = () 
*)

(* 
The first line is the same as `let () = print_endline "hi"` except more
permissive: `_` accepts any type, `()` only accepts `unit`. In practice, prefer
`let () = ...` for side-effecting calls because it documents intent (and catches
the case where you forgot to return `unit`).
*)

let _ = 3 + 4
(*=> - : int = 7 *)

(* 
A related convention: a name starting with `_` (like `_unused`) tells the
compiler "I am binding this, but I might not use it; do not warn me". This is
useful in pattern matching when you want to _name_ something for documentation
but never reference it.
*)
