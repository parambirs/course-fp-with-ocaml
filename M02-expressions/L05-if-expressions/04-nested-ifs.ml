(* 
Branches can themselves be `if`-expressions
*)
let sign x = if x > 0 then 1 else if x < 0 then -1 else 0
(*=> val sign : int -> int = <fun> *)

(* 
`else if` is just `else (if ... then ... else ...)`
*)
let sign x = 
	if x > 0 then 1 
	else (if x < 0 then -1 else 0)
(*=> val sign : int -> int = <fun> *)

(* 
Idiomatic OCaml leaves the parens off.
*)
