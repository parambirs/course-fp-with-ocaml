(* 
The wildcard `_` *cannot be referenced on the right-hand side*; it binds nothing.
A variable name (even one starting with an underscore, like `_x`) *is* a binding,
and you can use it in the body.

The convention is: use `_` when you do not need the value; use a name that
starts with `_` when you want to *document* what the ignored piece is, but you
still do not intend to use it.
*)
let first_only (x, _) = x
(*=> val first_only : 'a * 'b -> 'a = <fun> *)

let _ = first_only (10, 20)
(*=> - : int = 10 *)

let first_only (x, y) = x
(* 
This also compiles and runs but the compiler might warn you: 
	`Warning 27 [unused-var-strict]: unused variable y.`
*)
