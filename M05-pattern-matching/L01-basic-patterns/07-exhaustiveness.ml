(* 
Here's a non-exhaustive match.
*)
let label = function 0 -> "zero" | 1 -> "one"
(*=> 
4 | let label = function 0 -> "zero" | 1 -> "one"
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: 2*)

(* 
The fix is either to add more specific clauses or to add a wildcard catch-all.
On finite types like booleans or small variants, you can usually enumerate every
case; on `int`, you almost always end with a wildcard.
*)