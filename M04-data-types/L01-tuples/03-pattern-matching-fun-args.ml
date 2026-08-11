(* 
Patterns can appear in function parameters too. Here is a function that computes
Euclidean distance between 2D points represented as pairs:
*)
let distance (x1, y1) (x2, y2) =
	let dx = x2 -. x1 in
	let dy = y2 -. y1 in
	sqrt ((dx *. dx) +. (dy *. dy))
(*=> val distance : float * float -> float * float -> float = <fun> *)

let _ = distance (0.0, 0.0) (3.0, 4.0)
(*=> - : float = 5. *)
