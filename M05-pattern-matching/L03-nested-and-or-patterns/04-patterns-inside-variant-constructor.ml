(* 
A pattern can also nest inside a variant constructor:
*)
type shape = Circle of float | Rectangle of float * float

let is_unit_circle = function
	| Circle 1.0 -> true
	| _ -> false
(*=> val is_unit_circle : shape -> bool = <fun> *)

let _ = is_unit_circle (Circle 1.0)
(*=> - : bool = true *)

let _ = is_unit_circle (Circle 2.0)
(*=> - : bool = false *)

let _ = is_unit_circle (Rectangle (1.0, 1.0))
(*=> - : bool = false *)

(* 
The pattern `Circle 1.0` is a constructor pattern (`Circle`) with a literal
pattern (`1.0`) for its payload. The match succeeds if both checks succeed:
the constructor is `Circle`, *and* its argument equals `1.0`. 

If you wrote `Circle x`, the second check would be "x is anything, bind it to
the name `x`".

If you wrote `Circle (_)` the second check would be "anything, do not bind".

The point is that a constructor's payload position takes any pattern; you choose
how specific to be.
*)

(* 
The same nesting works for tuple constructors:
*)
let is_unit_square = function
	| Rectangle (1.0, 1.0) -> true
	| _ -> false
(*=> val is_unit_square : shape -> bool = <fun> *)
