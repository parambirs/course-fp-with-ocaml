(* 
Pattern matching is, more than any single other feature, what makes OCaml _feel_
like OCaml.

OCaml's `match` is the equivalent of `switch`, or a sequence of `if`/`else if`,
or a dispatch table, with one important upgrade: the cases on the left can be
_structured patterns_, not just constants. The compiler will check that the
patterns cover every possibility, and warn when they do not. 
*)

(* 
Given an integer, we want to label `0`, `1`, and `2` by name, and call everything
else "many":
*)
let classify n = 
	match n with 
	| 0 -> "zero"
	| 1 -> "one"
	| 2 -> "two"
	| _ -> "many"
(*=> val classify : int -> string = <fun> *)

let _ = classify 1
(*=> - : string = "one" *)

let _ = classify 5
(*=> - : string = "many" *)

(* 
A `match` is an _expression_, not a statement. Its value is the right-hand side
of whichever clause matched. So you can write `let label = match n with ...`, or
pass a `match` as a function argument, or use it as the body of another expression.

The first pattern that matches wins. The clauses are tried in order, top to bottom.
As soon as one matches, its right-hand side runs and the others are skipped.

The leading `|` before the first clause is optional. Many codebases include it
for visual alignment with the rest.
*)

let _ =
	match 42 with
	| 0 -> "zero"
	| n -> "non-zero: " ^ string_of_int n
(*=> - : string = "non-zero: 42" *)

(* 
Three pattern forms for this lecture:
1. **Literal patterns**: match a specific value (`0`, `'a'`, `"hello"`, `true`).
		The check is the structural equality (`=`) check. Two strings with the same
		bytes match; two records with the same fields match. The literal pattern is
		the workhorse for "is this the special case I want to handle?"
2. **Variable patterns**: any name starting with a lowercase letter (`x`, `result`,
		`_data`). Matches _anything_ and give the matched value a name. So in the
		example above, the pattern `n` matches `42` (because it matches everything),
		and inside the body `string_of_int n` produces `"42"`.
3. **The wildcard `_`** matches anything, just like a variable pattern, but binds 
		no name. The difference is purely about whether you intend to use the value.
		Two reasons to reach for `_`:
		- You want a catch-all clause and do not need to refer to the matched value.
			`| _ -> "default"` is the standard way to write this.
		- You want to destructure a value but ignore some piece of it. `| (x, _) -> x`
			extracts the first component of a pair without giving the second a name.

Development tooling warns about unused pattern variables: dune's default build
profile enables warning 27. The bare toplevel leaves that warning off, so there
it stays silent. 
*)
