(* 
Guards suppress exhaustiveness. The compiler treats a guarded clause as "may fail",
so the cases covered by a guarded pattern are not considered part of the total.
The fix is to add an unguarded catch-all.
*)
let classify = function
	| n when n > 0 -> "positive"
	| n when n < 0 -> "negative"
	| _ -> "zero"
(*=> val classify : int -> string = <fun> *)

(* 
The lesson: when you write a guarded clause, *always* finish the match with at
least one unguarded clause, even if it seems redundant to you.	
*)
