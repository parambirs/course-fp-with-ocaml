(* 
Because `let .. in` is an expression, the body e2 can be another `let ... in`.
Chain them to compute intermediate values:
*)
let _ =
	let x = 5 in
	let y = 10 in
	x + y
(*=> - : int = 15 *)

(* 
The parsing is right-associative:
let x = 5 in (let y = 10 in x + y)

For evaluating it, we go from outer expression to inner expression:
	let x = 5 in (let y = 10 in x + y)
-> 	let y = 10 in 5 + y 	[x := 5]
-> 5 + 10					[y := 10]
-> 15
*)

(* 
You can also let-bind an entire `let`.
*)
let _ =
	let x = 5 in
	let y =
		let z = 10 in
		z + z
	in
	x + y 
(*=> - : int = 25 *)
