(* 
The mental model for 
	`match v with | p1 -> e1 | p2 -> e2 | ...`
is:

1. Evaluate `v` to a value
2. Try to match that value against `p1`
3. If `p1` matches: bind any variables that `p1` introduces, then evaluate `e1`.
	 That is the answer.
4. If `p1` does not match: try `p2`. And so on.
5. If no pattern matches: raise `Match_failure` at runtime.

The "match" check itself is structural.
- A literal pattern `0` matches the value `0`.
- A variable pattern always matches and records the binding.
- A wildcard always matches and records nothing.
- Patterns we will see later (tuples, constructors, lists) match piece by piece.

The *value* `v` is evaluated exactly once. 
*)

let _ =
	match Random.int 10 with
	| 0 -> "rolled zero"
	| _ -> "rolled non-zero"
(* = "rolled zero" or "rolled non-zero", at random *)

(* 
The `Random.int 10` call happens once; the resulting number is the thing the
patterns inspect. 
*)
