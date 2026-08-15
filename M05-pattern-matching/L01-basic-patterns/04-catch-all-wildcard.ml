(* 
The wildcard is the standard way to write a default clause:
*)
let direction_label s =
	match s with
	| "n" -> "north"
	| "s" -> "south"
	| "e" -> "east"
	| "w" -> "west"
	| _ -> "unknown"
(*=> val direction_label : string -> string = <fun> *)

let _ = direction_label "n"
(*=> - : string = "north" *)

let _ = direction_label "x"
(*=> - : string = "unknown" *)

(* 
A small caution about catch-all wildcards on variant types: they suppress
exhaustiveness checking. If you have a variant type with five constructors and
you write four specific cases plus a wildcard, and then later add a sixth
constructor, the compiler will *NOT* warn you.

Use the wildcard freely on `int`s and `string`s, where there is no other way
to enumerate the cases; use it more cautiously on variants.
*)
