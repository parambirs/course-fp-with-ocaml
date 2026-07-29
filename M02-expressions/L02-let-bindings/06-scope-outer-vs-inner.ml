(* 
When a local `let ... in` shadows an outer binding, the inner binding is in scope
only inside its `in` expression. Outside, the outer binding is restored.
*)
let x = 100
(*=> val x : int = 100 *)

let _ = 
	let x = 1 in
	x
(*=> - : int = 1 *)

let _ = x
(*=> - : int = 100 *)
