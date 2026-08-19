(* 
Or-patterns can appear *anywhere* a pattern can appear, including inside other
patterns.
*)
let summary = function
	| (0 | 1) :: _ -> "starts with 0 or 1"
	| _ :: _ -> "starts with something else"
	| [] -> "empty"
(*=> val summary : int list -> string = <fun> *)

let _ = summary [ 0; 5; 6 ]
(*=> - : string = "starts with 0 or 1" *)

let _ = summary [ 1; 5; 6 ]
(*=> - : string = "starts with 0 or 1" *)

let _ = summary [ 5; 6 ]
(*=> - : string = "starts with something else" *)

let _ = summary []
(*=> - : string = "empty" *)

let starts_nonpositive = function
	| (0 | -1 | -2 | -3) :: _ -> "small non-positive"
	| _ -> "other"
(*=> val starts_nonpositive : int list -> string = <fun> *)
