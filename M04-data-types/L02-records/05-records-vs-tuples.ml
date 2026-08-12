(* 
Suppose you want to model a _rectangle_ by two corner points.

The tuple form would be `(int * int) * (int * int)`. Which point is which corner?
The type does not say; callers have to guess (or read the doc comment).

With records:
*)
type rectangle = {
	bottom_left: int * int;
	top_right: int * int;
}
(*=> type rectangle = { bottom_left : int * int; top_right : int * int; } *)

let r = { bottom_left = (1, 2); top_right = (5, 6) }
(*=> val r : rectangle = {bottom_left = (1, 2); top_right = (5, 6)} *)

(* 
Use a record when:
- more than three fields
- fields have meaningful names (`first_name`, `phone`)
- positions are _not_ self evident (rectangle corners)
- you want functional update of a few fields (`with`)

Use a tuple when:
- two or three components; positions _are_ self-evident
- short-lived (destructure right after building)
*)

(* 
A counter-example: a 2D point. Both options work. `(x, y)` is fine and brief.
`{ x; y }` is more explicit but verbose. Most OCaml code uses records for points
too, because once you have a _named_ type `point`, every function signature that
takes or returns one says so unambiguously. A function that accepts `float * float`
is ambiguous: it could be a point, a vector, a rectangle's dimensions, anything.
*)
