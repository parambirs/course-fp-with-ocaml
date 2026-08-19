(* 
A pattern can contain _other patterns_ inside it, exactly the way a value
contains other values.

1. Nested patterns: a pattern inside another pattern. `Some(x, _)` is a pattern
	with a tuple pattern inside a constructor pattern. `(0, _) :: _` is a pattern
	with a tuple inside a cons inside another cons-context.
2. Or-patterns: alternation. `1 | 2 | 3` is a pattern that matches `1`, `2`, or
	`3`. Or-patterns let you give several shapes the same right-hand side.
*)

(* 
Patterns inside constructors - the most common nested pattern is to look inside
a constructor's payload. 

Suppose we want to describe where a point sits relative to the axes. Without any
nesting, you would write the logic as a cascade of `if`s on the two fields:
*)
type point = { x : float; y : float }

let describe p =
	if p.x = 0.0 && p.y = 0.0 then "origin"
	else if p.x = 0.0 then "on the y-axis"
	else if p.y = 0.0 then "on the x-axis"
	else "somewhere else"
(*=> val describe : point -> string = <fun> *)

let _ = describe { x = 0.0; y = 0.0 }
(*=> - : string = "origin" *)

let _ = describe { x = 3.0; y = 0.0 }
(*=> - : string = "on the x-axis" *)

let _ = describe { x = 1.0; y = 2.0 }
(*=> - : string = "somewhere else" *)

(* 
It works, but the shape of the four cases is buried inside boolean tests. A
_record pattern_ with nested field-patterns lets us write the same function as
a single match:
*)
let describe = function
	| { x = 0.0; y = 0.0 } -> "origin"
	| { x = 0.0; y = _ } 	 -> "on the y-axis"
	| { x = _; y = 0.0 }	 -> "on the x-axis"
	| { x = _; y = _ }     -> "somewhere else"
(*=> val describe : point -> string = <fun> *)

let _ = describe { x = 0.0; y = 0.0 }
(*=> - : string = "origin" *)

let _ = describe { x = 3.0; y = 0.0 }
(*=> - : string = "on the x-axis" *)

let _ = describe { x = 1.0; y = 2.0 }
(*=> - : string = "somewhere else" *)

(* 
Notice that inside the curly braces, we are not just listing field names: each
field is matched against a _pattern_. `x = 0.0` is the field-match pattern "`x`
must equal `0.0`". `y = _` is "`y` can be anything". Both are sub-patterns of 
the larger record pattern. 

When you read the clause `{ x = 0.0; y = 0.0 }`, read it as: this record's `x`-
field matches `0.0`, _and_ its `y`-field matches `0.0`. Both must hold.
*)
