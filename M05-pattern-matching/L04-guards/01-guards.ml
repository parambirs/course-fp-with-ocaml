(* 
- A pattern matches on _shape_ (this constructor, that literal)
- A guard matches on _computation_: positive int, long string.
- Syntax: `| pat when <bool-expr> -> rhs`
- The clause fires only if the pattern matches _and_ the guard is true.
- Patterns are restricted to _shape_ (not arbitrary computation): that is what
	makes exhaustiveness decidable
- Cost: the checker treats `when EXPR` opaquely, so guarded clauses opt out of
	the exhaustiveness check.
*)

let sign = function
	| n when n > 0 -> "positive"
	| n when n < 0 -> "negative"
	| _ -> "zero"
(*=> val sign : int -> string = <fun> *)

let _ = sign 5
(*=> - : string = "positive" *)

let _ = sign (-3)
(*=> - : string = "negative" *)

let _ = sign 0
(*=> - : string = "zero" *)

(* 
Each clause has a pattern (`n` or `_`) and *optionally* a guard.

The guard is an arbitrary OCaml expression of type `bool`, not a new mini-language.
You can call functions, do arithmetic, compare strings, anything that returns a
`bool`.
*)

(* 
Without guards, you would write `sign` with nested `if`:
*)
let sign n =
	if n > 0 then "positive"
	else if n < 0 then "negative"
	else "zero"

(* 
The guarded `match` version is preferred when:
- You are already pattern matching for other reasons (the function dispatches on
	a variant, say, and you also need a numerical predicate)
- You want the cases lined up vertically, with pattern and predicate side by side.

If the entire body is just a chain of threshold comparisons (as in `sign`), nested
`if`s are fine. 
*)

(* 
The pattern can do _most_ of the work, with the guard filtering the rest:
*)
let report = function
	| x, y when x = y -> "diagonal"
	| x, _ when x = 0 -> "on the y-axis"
	| _, y when y = 0 -> "on the x-axis"
	| _ -> "elsewhere"
(*=> val report : int * int -> string = <fun> *)

let _ = report (1, 1)
(*=> - : string = "diagonal" *)

let _ = report (0, 5)
(*=> - : string = "on the y-axis" *)

let _ = report (3, 0)
(*=> - : string = "on the x-axis" *)

let _ = report (2, 4)
(*=> - : string = "elsewhere" *)

(* 
The first clause has a guard `x = y` that compares the two components of the pair.
_This is the kind of test pure patterns cannot express_. 

For the second clause, we could equivalently write `| (0, _) -> "on the y-axis"`
with a pure literal pattern. The guarded version generalises: swap `x = 0` for
`x < 0` or `x mod 2 = 0` and you have a predicate-on-a-bound-value that pure
patterns can not write.
*)

(* 
A guard can use any name that the pattern in the _same clause_ introduces. It 
cannot peek at bindings from other clauses, and it cannot use names that have
not been bound yet.
*)
let starts_negative = function
	| [] -> false
	| x :: _ when x < 0 -> true
	| _ -> false
(*=> val starts_negative : int list -> bool = <fun> *)

let _ = starts_negative [ -3; 5; 7 ]
(*=> - : bool = true *)

let _ = starts_negative [ 1; 2; 3 ]
(*=> - : bool = false *)

let _ = starts_negative []
(*=> - : bool = false *)

