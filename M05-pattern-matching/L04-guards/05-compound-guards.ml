(* 
A guard is just `bool`, so you can combine multiple conditions with `&&` and `||`
*)
let in_range n = function
	| low, high when low <= n && n <= high -> true
	| _ -> false
(*=> val in_range : 'a -> 'a * 'a -> bool = <fun> *)

(* 
For complex guards, you can also call a named predicate
*)
let valid_pair = function
	| a, b when a < b -> true
	| _ -> false
(*=> val valid_pair : 'a * 'a -> bool = <fun> *)

(* 
If the predicate gets large, lift it to a named function and call it from the
guard. Keeps the `match` readable.
*)
