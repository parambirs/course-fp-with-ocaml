(* 
Write `is_unit_shape : shape -> bool` that returns `true` for `Circle 1.0` or 
`Rectangle (1.0, 1.0)`, and `false` for any other shape. Use a single clause 
whose left side is an or-pattern combining the two nested literal patterns.
*)
type shape = Circle of float | Rectangle of float * float

let is_unit_shape = function
	| Circle 1.0 | Rectangle (1.0, 1.0) -> true
	| _ -> false
(*=> val is_unit_shape : shape -> bool = <fun> *)

let _ = is_unit_shape (Circle 1.0)
(*=> - : bool = true *)

let _ = is_unit_shape (Rectangle (1.0, 1.0))
(*=> - : bool = true *)

let _ = is_unit_shape (Circle 2.0)
(*=> - : bool = false *)
