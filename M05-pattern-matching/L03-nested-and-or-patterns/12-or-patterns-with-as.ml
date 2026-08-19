(* 
The main use of `as` is with or-patterns. If you want a name for *whichever
alternative happened to match* for an or-pattern (`p1 | p2 | ...`), `as` is the
only way to do it.
*)
let classify = function
	| (0 | 1 | 2) as small -> Printf.sprintf "small: %d" small
	| (10 | 20 | 30) as round -> Printf.sprintf "round: %d" round
	| n -> Printf.sprintf "other: %d" n
(*=> val classify : int -> string = <fun> *)

let _ = classify 1
(*=> - : string = "small: 1" *)

let _ = classify 20
(*=> - : string = "round: 20" *)

let _ = classify 7
(*=> - : string = "other: 7" *)
