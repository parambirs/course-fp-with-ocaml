(* 
Write `triangle_kind : int * int * int -> string` that classifies a triangle by 
its sides:

- `"equilateral"` when all three are equal,
- `"isosceles"` when exactly two are equal,
- `"scalene"` when all three differ.

Use a tuple pattern with `when`-guards comparing the bound names; no `if`/`else`.
*)
let triangle_kind = function
	| (x, y, z) when x == y && y == z -> "equilateral"
	| (x, y, z) when x == y || x == z || y == z -> "isosceles"
	| _ -> "scalene"
(*=> val triangle_kind : 'a * 'a * 'a -> string = <fun> *)

let _ = triangle_kind (3, 3, 3)
(*=> - : string = "equilateral" *)

let _ = triangle_kind (5, 5, 8)
(*=> - : string = "isosceles" *)

let _ = triangle_kind (3, 4, 5)
(*=> - : string = "scalene" *)
