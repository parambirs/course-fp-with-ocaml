(* 
The exhaustiveness checker takes the type of the matched value and computes the
set of _value shapes_ that type admits. 
- For a variant, that is the set of constructors (with their payload patterns). 
- For a tuple, the cross product of each component's shapes. 
- For a record, the set of all field combinations.

It then takes your clauses and subtracts the shapes they cover. If the remainder
is non-empty, the match is non-exhaustive, and the compiler reports a witness
from the remainder.

This is a _purely structural_ check. It does not reason about arithmetic, strings,
or arbitrary computation.

So on `int`, the compiler treats every literal pattern as covering one specific
value and warns unless you have a wildcard or a variable pattern that catches
everything else.

On `string`, the same: literals cover only themselves; you need a catch-all.
*)
let small = function
	| 0 -> "zero"
	| 1 -> "one"
	| 2 -> "two"
(* 
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: 3

val small : int -> string = <fun>
*)

(* 
The fix:
*)
let small = function
	| 0 -> "zero"
	| 1 -> "one"
	| 2 -> "two"
	| _ -> "many"
(*=> val small : int -> string = <fun> *)
