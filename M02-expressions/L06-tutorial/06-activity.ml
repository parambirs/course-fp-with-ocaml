(* 
Write `sign : int -> int` that returns `-1` for negative inputs, `0` for zero,
and `1` for positive inputs.
*)
let sign x =
	if x < 0 then -1
	else if x > 0 then 1
	else 0
(*=> val sign : int -> int = <fun> *)

(* 
Now write the float version: `sign_f : float -> float` returning `-1.0`, `0.0`,
`1.0`.
*)
let sign_f x =
	if x < 0.0 then -1.0
	else if x > 0.0 then 1.0
	else 0.0
(* val sign_f : float -> float = <fun> *)

(* 
Compare the two versions. The _logic_ is identical. What changed is the _literals_.
OCaml made you write out the type choice; the algorithm itself didn't change.
This is the cost of the no-implicit-conversion rule. The benefit is that anyone
reading either function knows unambiguously what types are involved.
*)

(* 
Could you replace the three-way `if` in `sign` with arithmetic? Almost; one `if`
survives:
*)
let sign_arith x = if x = 0 then 0 else x / abs x
(*=> val sign_arith : int -> int = <fun> *)

let _ = sign_arith 5
(*=> - : int = 1 *)

let _ = sign_arith (-3)
(*=> - : int = -1 *)

let _ = sign_arith 0
(*=> - : int = 0 *)

(* 
It is more compact than the three-branch `if`, but arguably less clear: a reader
has to think to convince themselves that the formula gives the right answer. The
three-branch version _reads_ like the specification.

This is a general theme: _cleverness_ and _clarity_ are different virtues, and
clarity usually wins.
*)
