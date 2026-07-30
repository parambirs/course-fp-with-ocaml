(* 
A two-function problem: a shipping table that computes cost from a package's
weight (kg), and a labeller that categorises the cost as "cheap", "standard",
or "premium".
*)
let shipping_cost weight =
	if weight < 1.0 then 5.0
	else if weight < 5.0 then 10.0
	else if weight < 20.0 then 25.0
	else 100.0
(*=> val shipping_cost : float -> float = <fun> *)

let shipping_label weight =
	let cost = shipping_cost weight in
	if cost < 10.0 then "cheap"
	else if cost < 25.0 then "standard"
	else "premium"
(*=> val shipping_label : float -> string = <fun> *)

let _ = shipping_label 2.5
(*=> - : string = "standard" *)

(* 
The pattern `let cost = shipping_cost weight in if cost < ... else ...` is
idiomatic: when you need to inspect the same value at several thresholds, name
it once and compare repeatedly. Without the `let`, you would compute 
`shipping_cost weight` three times in the if-chain (once for each threshold),
which is wasteful and clutters the code.
*)
