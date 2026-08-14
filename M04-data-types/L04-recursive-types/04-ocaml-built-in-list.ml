(* 
The standard library defines `list` as a parameterised recursive variant:
*)
type 'a list =
	| []
	| (::) of 'a * 'a list

(* 
`[]` and `::` are constructors, just like our `Nil` and `Cons`. In fact, `[]`
is informally called *nil* and `::` is informally called *cons* (the names come
from Lisp).

The standard library uses `[]` and `::` because of a small amount of *syntactic
sugar*:
- The constructors are written as `[]` and `::` instead of alphabetic identifiers.
	Most variant constructors must start with a capital letter, `[]` and `::` are
	special-cased.
- `::` is an infix operator: `1 :: rest` rather than `:: (1, rest)`
- The bracket literal `[1; 2; 3]` desugars to `1 :: 2 :: 3 :: []`
*)

(* 
A value of type `'a list` is one of two shapes:
- `[]`: the empty list
- `x :: rest`: an element `x` (of type `'a`) prepended to another `'a list` named
	`rest`.
*)