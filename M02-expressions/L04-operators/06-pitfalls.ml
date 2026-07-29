(* 
Pitfall 1: `+` instead of `+.`
*)
let area r = 3.14159 * r * r
(* Fix: *)
let area r = 3.14159 *. r *. r
(*=> val area : float -> float = <fun> *)

(* 
Pitfall 2: implicit conversion that isn't there
*)
let _ = "value: " ^ 5
(* Fix: *)
let _ = "value: " ^ string_of_int 5
(*=> - : string = "value: 5" *)

(* 
Pitfall 3: subtraction looks like unary minus
*)
let _ = abs -5
(* Fix: *)
let _ = abs (-5)
(*=> - : int = 5 *)

(* 
Pitfall 4: comparison chains are not a thing
*)
let _ =
	let x = 5 in
	0 < x < 10	(* this works only in Python *)
(* Fix: *)
let _ =
	let x = 5 in
	0 < x && x < 10
(*=> - : bool = true *)
