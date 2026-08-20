(* 
Exhaustiveness has a sibling check: **redundancy**.

The exhaustiveness check (warning 8) finds clauses that *should* exist but don't.
The redundancy check (warning 11) finds clauses that *do* exist but will never
fire: an earlier clause already covers every value the later one would.
*)
type traffic_light = Red | Yellow | Green | FlashingRed

let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| Green -> "go"
	| FlashingRed -> "stop, then proceed with caution"
	| Red -> "redundant"
(*=>
15 | 	| Red -> "redundant"
     	  ^^^
Warning 11 [redundant-case]: this match case is unused.

val action : traffic_light -> string = <fun> *)

let _ = action Red
(*=> - : string = "stop" *)

(* 
Warning 11 fires when a clause is _shadowed_ by an earlier one. 
*)

let label = function
	| n -> "got " ^ string_of_int n
	| 0 -> "zero"
(*=> 
Warning 11 [redundant-case]: this match case is unused.

val label : int -> string = <fun>
*)

(* 
The two warnings (8 for missing, 11 for redundant) together give the compiler
complete coverage of your match: every gap is flagged, and every dead branch is
flagged.
*)
