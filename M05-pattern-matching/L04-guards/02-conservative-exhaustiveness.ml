(* 
Consider this match, where the two guards together _logically_ cover every 
integer.

The guards `n > 0` and `n <= 0` between them handle every `n`. We can see that.
The compiler cannot, and it still warns (warning 8).
*)
let classify n =
	match n with
	| n when n > 0 -> "positive"
	| n when n <= 0 -> "non-positive"
(*=> 
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  All clauses in this pattern-matching are guarded.

val classify : int -> string = <fun>
*)

(* 
The exhaustiveness checker reasons about _patterns_, not about arbitrary boolean
expressions. A guard might call a function, read from a file, depend on state;
from the compiler's point of view every guard is a black box that "might fail at
runtime". 

Add an unguarded clause (or wildcard) to close the match.
*)

(* 
When the gap is real, the compiler is right; when the guards happen to be total,
the compiler errs on the side of warning anyway. Compare a version with a genuine
gap.
*)
let classify n =
	match n with
	| n when n > 0 -> "positive"
	| n when n < 0 -> "negative"
(*=> 
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  All clauses in this pattern-matching are guarded.

val classify : int -> string = <fun>
*)

(* 
Here zero really is uncovered: at runtime `classify 0` raises `Match_failure`.
*)

let _ = classify 0
(*=> Exception: Match_failure ("//toplevel//", 2, 1). *)

(* 
The fix in both cases is the same: add an unguarded clause that covers the rest.
*)
let classify n =
	match n with
	| n when n > 0 -> "positive"
	| n when n < 0 -> "negative"
	| _ -> "zero"
(*=> val classify : int -> string = <fun> *)

let _ = classify 5
(*=> - : string = "positive" *)

let _ = classify (-3)
(*=> - : string = "negative" *)

let _ = classify 0
(*=> - : string = "zero" *)

(* 
So the rule for guards is: **add an unguarded catch-all to close the match**,
unless you are certain the guarded clauses are total (and you don't mind the
warning).
*)
