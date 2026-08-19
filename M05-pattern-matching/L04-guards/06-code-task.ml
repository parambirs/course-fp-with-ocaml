(* 
A football scoreline is a pair `(ours, theirs)` of goal counts. Write 
`match_result : int * int -> string` that returns:

- "win" when we scored more than they did,
- "loss" when they scored more than we did,
- "draw" otherwise.

Use a tuple pattern with `when`-guards that compare the two bound names. Make 
sure the match is exhaustive (no warning 8).
*)
let match_result = function
	| (ours, theirs) when ours > theirs -> "win"
	| (ours, theirs) when ours < theirs -> "loss"
	| _ -> "draw"
(*=> val match_result : 'a * 'a -> string = <fun> *)
