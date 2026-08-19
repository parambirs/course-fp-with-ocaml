(* 
Don't reach for guards when a pattern would do. Guards extend what you can express,
but they are not free. Each guard suppresses some compiler help. So a useful
discipline: do not reach for a guard when a pure pattern would express the same
thing.
*)

(* heavy *)
let is_origin = function
	| x, y when x = 0.0 && y = 0.0 -> true
	| _ -> false
(*=> val is_origin : float * float -> bool = <fun> *)

(* 
This works, but it is unnecessarily heavy. The pattern can do the comparison
directly.
*)

(* clean *)
let is_origin = function
	| (0.0, 0.0) -> true
	| _ -> false
(*=> val is_origin : float * float -> bool = <fun> *)

let _ = is_origin (0.0, 0.0)
(*=> - : bool = true *)

let _ = is_origin (1.0, 2.0)
(*=> - : bool = false *)

(* 
Reach for `when` only when the pattern language is not enough:
- Numeric inequalities: `n > 0`, `n <= max_size`
- String predicates: `String.length s > 5`, `String.starts_with ~prefix:"foo" s`
- Relationships between two bound names: `x = y`, `a < b`
- Calls to external predicates: `is_valid_name`

These are things the pattern language cannot encode. For anything else, prefer
the pattern.
*)
