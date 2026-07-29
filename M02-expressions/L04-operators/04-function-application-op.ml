(* 
Function application is its own "operator". No parentheses or commas
required. 
*)
let _ = succ 5
(*=> - : int = 6 *)

let _ = max 3 7
(*=> - : int = 7 *)

let _ = String.length "hello"
(*=> - : int = 5 *)

(* 
Function application is _left-associative_: `f x y` parses as `(f x) y`.
So when you nest calls, you need parentheses to group.
*)
let _ = succ (max 3 7)
(*=> - : int = 8 *)
(*
Without the parentheses, OCaml would parse this as `succ max 3 7`, i.e.
`((succ max) 3) 7`: try to apply `succ` to `max`, which the compiler rejects.
*)

(* 
The reason OCaml does this (no parentheses on function call) is that it makes
_partial application_ (supplying some but not all arguments and getting back a
function) a natural reading.
*)
