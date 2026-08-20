(* 
The checker handles nested patterns too. Take a pair of booleans:
*)
let category = function
	| true, true -> "both"
	| true, false -> "only first"
	| false, true -> "only second"
(*=> 
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: (false, false)

val category : bool * bool -> string = <fun> *)

let _ = category (false, false)
(*=> Exception: Match_failure ("//toplevel//", 1, 15). *)

(* 
The compiler enumerated the 2x2 grid of boolean pairs, subtracted the three
covered combinations, and produced `(false, false)` as the missing one. Same
idea applies to a tuple of variants, a record of variants, or a tree of 
constructors.

This is also how you can see that the check is _not_ about types alone but about
*constructors*. The boolean type has two constructors (`true`, `false`); a pair
of booleans has four constructor combinations; the check enumerates them.
*)
