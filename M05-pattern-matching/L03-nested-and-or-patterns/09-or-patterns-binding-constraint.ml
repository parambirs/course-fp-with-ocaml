(* 
Every alternative of an or-pattern must bind _exactly the same set of variables_,
at _the same types_.

That is, if the left alternative binds `x : int`, the right alternative must also
bind `x : int`. Not `y`; not `x` at a different type. The reason is that the 
right-hand side of the clause references those names, and the compiler needs to
know they are bound regardless of which alternative succeeded.
*)

type tagged = A of int | B of int

let _ = 
	match A 5 with
	| A x | B y -> (* Error: Variable x must occur on both sides of this | pattern *)
		x 

(* 
Fix: use the same name in each alternative
*)
let to_int = function 
	| A x | B x -> x
(*=> val to_int : tagged -> int = <fun> *)

let _ = to_int (A 5)
(*=> - : int = 5 *)

let _ = to_int (B 7)
(*=> - : int = 7 *)

(* 
This constraint is what makes or-patterns *type-safe*: the compiler can guarantee,
just from the pattern, that the right-hand side has consistent types for all the
names it references.
*)
