(* 
A small utility function for "divide safely":
*)
let safe_divide a b = if b = 0.0 then 0.0 else a /. b
(*=> val safe_divide : float -> float -> float = <fun> *)

let scaled value scale offset =
	safe_divide (value +. offset) scale
(*=> val scaled : float -> float -> float -> float = <fun> *)

let _ = scaled 100.0 4.0 5.0
(*=> - : float = 26.25 *)

let _ = scaled 100.0 0.0 5.0
(*=> - : float = 0. *)

(* 
Replacing a bad case with a "sentinel" value (returning `0.0` for divide-by-zero)
is a _design decision_, and not always the right one. The sentinel can hide
real bugs: if your caller didn't notice that you returned `0.0`, they might
incorporate it into a subsequent computation and silently produce nonsense.

The alternatives are:
- Raise an exception so the caller has to handle the case explicitly.
- Return an `option` or `result` type that encodes "this might be a valid
	number, or it might be 'no answer'". Forces the caller to check.
*)
