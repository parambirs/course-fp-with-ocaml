let grade_letter score =
	if score >= 90 then "A"
	else if score >= 80 then "B"
	else if score >= 70 then "C"
	else if score >= 60 then "D"
	else "F"
(*=> val grade_letter : int -> string = <fun> *)

let _ = grade_letter 87
(*=> - : string = "B" *)

(* 
The chain is, formally, a deeply nested single `if`-expression:

`if E1 then "A" else (if E2 then "B" else (if E3 then "C" else (if E4 then "D" else "F")))`

OCaml allows you to write `else if` to make the chain readable.
*)

(* 
For multi-way branching on a _value's structure_ (rather than on threhold
comparisons), the better tool is pattern matching. Use `if` chains when you have
threshold comparisons or boolean predicates, use `match` when you are unpacking
a value.
*)
