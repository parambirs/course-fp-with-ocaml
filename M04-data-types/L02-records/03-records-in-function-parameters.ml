(* 
A function that takes a record can access fields either by dot or by destructuring
in the parameter pattern.
*)
type point = { x : float; y : float }

let distance p q =
	let dx = q.x -. p.x in
	let dy = q.y -. p.y in
	sqrt ((dx *. dx) +. (dy *. dy))
(*=> val distance : point -> point -> float = <fun> *)

let _ = distance { x = 0.0; y = 0.0 } { x = 3.0; y = 4.0 }
(*=> - : float = 5. *)

(* 
The same function, written with destructured parameters:
*)
let distance { x = x1; y = y1 } { x = x2; y = y2 } =
	let dx = x2 -. x1 in
	let dy = y2 -. y1 in
	sqrt ((dx *. dx) +. (dy *. dy))
(*=> val distance : point -> point -> float = <fun> *)

(* 
There is no functional difference between the two styles. Use whichever makes
the function read more clearly. For functions that touch two or three fields
of a five-field record, dot syntax is usually cleaner; for functions that use
every field, destructuring is nicer.
*)
