(* 
- `unit` - OCaml's "no useful value" type.
- Exactly one value, written () (empty tuple).
- Functions that exist for their side effects return `unit`.
*)

let _ = print_endline "first"
(* 
first
- : unit = () 
*)

let _ = print_endline "second"
(* 
second
- : unit = () 
*)

let _ = print_endline "third"
(* 
third
- : unit = () 
*)

(* 
unit vs. void

In C, C++, Java, etc., `void` means "this function does not return a useful
value". The difference from `void` is that in OCaml (as in Rust), `unit` is 
a real type with a real value `()`. You can store `()` in a list
(`[(); (); ()]` is a valid OCaml list of length 3) or return `()` from a
function.

Storing and returning are unusual; the value carries no information so it is
hard to do anything useful with one. _Taking_ `()` as an argument, on the 
other hand, is everyday OCaml: `fun () -> ...` is the standard idiom for a
_thunk_, a computation deferred until someone calls it.
*)