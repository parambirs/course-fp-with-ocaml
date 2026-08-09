(* 
`and` is not limited to two definitions. Define `mod3_eq_0`, `mod3_eq_1`, 
`mod3_eq_2 : int -> bool` for non-negative `n`, using only "subtract 1, compare 
to 0" (no `mod`, no `if`-on- arithmetic). The three functions must call each other:

let rec mod3_eq_0 n = ???
and mod3_eq_1 n = ???
and mod3_eq_2 n = ???
*)
let rec mod3_eq_0 n = 
	if n = 0 then true else mod3_eq_2 (n - 1)
and mod3_eq_1 n = 
	if n = 0 then false else mod3_eq_0 (n - 1)
and mod3_eq_2 n = 
	if n = 0 then false else mod3_eq_1 (n - 1)
(*=>
val mod3_eq_0 : int -> bool = <fun>
val mod3_eq_1 : int -> bool = <fun>
val mod3_eq_2 : int -> bool = <fun>
*)

let _ = mod3_eq_0 9
(*=> - : bool = true *)
let _ = mod3_eq_1 10
(*=> - : bool = true *)
let _ = mod3_eq_2 11
(*=> - : bool = true *)

(* 
One important property of this example: every recursive call is in tail position.
OCaml's tail-call optimisation handles tail calls _between_ mutually recursive
functions, not just self calls. So `mod3_eq_0 1_000_000` runs in constant
stack space. Each recursive tail call reuses the current frame for the next call.
*)
