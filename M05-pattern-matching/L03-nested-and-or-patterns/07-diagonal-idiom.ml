(* 
A common shape in real code is "the answer depends on the combination of two 
values". The classic case is comparing two `option`s. The obvious way is to nest
one `match` inside another, once per value:
*)
let combine a b =
	match a with
	| None -> (
		match b with 
		| None -> "both empty"
		| Some _ -> "second only")
	| Some _ -> (
		match b with
		| None -> "first only"
		| Some _ -> "both present")
(*=> val combine : 'a option -> 'b option -> string = <fun> *)

let _ = combine (Some 1) None
(*=> - : string = "first only" *)

(* 
It works, but the structure is muddled. Inner `match` needs parentheses (or 
`begin...end`). Worse, exhaustiveness checking happens twice (once per match) 
instead of on the cross-product.

The cleaner option is to _form a tuple_ of the two values and match the whole
tuple at once. `match a, b with` is shorthand for `match (a, b) with`: the
comma forms an implicit tuple, and each clause matches a pair of patterns.

The four clauses line up visually, the cases read in any order, and the compiler
checks exhaustiveness on the 2x2 cross-product in one pass. Reach for the tuple
form whenever the answer depends on the _combination_ of two (or more) related
values.
*)

let combine a b =
	match (a, b) with
	| None, None -> "both empty"
	| Some _, None -> "first only"
	| None, Some _ -> "second only"
	| Some _, Some _ -> "both present"
(*=> val combine : 'a option -> 'b option -> string = <fun> *)

let _ = combine (Some 1) None
(*=> - : string = "first only" *)

let _ = combine None None
(*=> - : string = "both empty" *)

let _ = combine (Some 1) (Some 2)
(*=> - : string = "both present" *)
