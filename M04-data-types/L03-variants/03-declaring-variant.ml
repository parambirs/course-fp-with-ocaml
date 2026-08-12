(* 
The simplest variant is one whose alternatives carry no data:
*)
type direction = North | South | East | West

let d = North
(*=> val d : direction = North *)

(* 
Four constructors (`North`, `South`, `East`, `West`), separated by `|`. A value
of type `direction` is exactly one of these four.

The capitalisation is mandatory. OCaml uses the first character of an identifier
to distinguish a _constructor_ (starts with capital, denotes a variant case) from
a _variable_ (starts with lowercase, denotes a binding). 
*)

(* 
There is no implicit numeric encoding (C lets you write `North = 0` and treat
directions as ints; OCaml does not). If you want a mapping to ints, write a 
function:
*)
let int_of_direction d =
	if d = North then 0
	else if d = South then 1
	else if d = East then 2
	else 3
(*=> val int_of_direction : direction -> int = <fun> *)
