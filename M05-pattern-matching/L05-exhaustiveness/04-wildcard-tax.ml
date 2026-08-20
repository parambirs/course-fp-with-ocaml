(* 
There is one way to lose the exhaustiveness check benefit by accident: a `_`
catch-all on a variant. The catch-all tells the compiler "I have covered 
everything", so the match is exhaustive _as written_, and the compiler stops
checking.
*)
type traffic_light = Red | Yellow | Green

let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| _ -> "go"
(*=> val action : traffic_light -> string = <fun> *)

type traffic_light = Red | Yellow | Green | FlashingRed

let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| _ -> "go"
(*=> val action : traffic_light -> string = <fun> *)

let _ = action FlashingRed	(* = "go", silently! *)
(*=> - : string = "go" *)

(* 
`action FlashingRed` returns `"go"`. No warning. No error. The program ships,
and the bug is found in production: a flashing red light is treated like green.
*)
