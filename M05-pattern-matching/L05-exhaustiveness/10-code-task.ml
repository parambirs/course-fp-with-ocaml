(* 
Write `is_weekend : day -> bool` exhaustively, over the seven-constructor `day`
type the starter declares. Return `true` for `Sat` and `Sun`, `false` for the 
rest. Use an or-pattern to group, and **do not** use a wildcard.
*)
type day = Mon | Tue | Wed | Thu | Fri | Sat | Sun

let is_weekend = function
	| Sat | Sun -> true
	| Mon | Tue | Wed | Thu | Fri -> false
	