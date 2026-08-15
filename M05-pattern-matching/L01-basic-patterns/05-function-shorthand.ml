(* 
When a one-argument function's *whole body* is a `match` on the argument, OCaml
lets you skip the boilerplate.
*)

let classify n = match n with
	| 0 -> "zero"
	| 1 -> "one"
	| _ -> "many"
(*=> val classify : int -> string = <fun> *)

(* 
Instead of the above, you can write: *)

let classify = function
	| 0 -> "zero"
	| 1 -> "one"
	| _ -> "many"
(*=> val classify : int -> string = <fun> *)

(* 
The `function` keyword stands for "take one argument and immediately `match` on
it". Idiomatic OCaml uses `function` very often.

For one argument functions, prefer `function`.

The one limitation: `function` only matches on a _single_ argument, the 
function's input. 
*)
