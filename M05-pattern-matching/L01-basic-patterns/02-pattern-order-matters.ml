let classify n =
	match n with
	| x -> "variable: " ^ string_of_int x
	| 0 -> "this never fires"

let _ = classify 0
(*=> - : string = "variable: 0" *)

(* 
The variable pattern `x` matches everything, including `0`. The second clause is
unreachable.

The discipline is simple: **specific patterns first, general patterns last**.
Put your literal cases before any variable or wildcard catch-all.
*)
let classify n =
	match n with
	| 0 -> "zero"
	| x -> "non-zero: " ^ string_of_int x
	
let _ = classify 0
(*=> - : string = "zero" *)

let _ = classify 7
(*=> - : string = "non-zero: 7" *)
