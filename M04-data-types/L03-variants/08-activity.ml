(* 
Design a variant for a traffic-light controller. Cover four states:

- `Red`, `Green` (no payload).
- `Yellow of int` (seconds remaining).
- `Off` (no payload, e.g. an outage).

Declare the type and construct one example value of each constructor.
*)
type traffic_ligt =
	| Red
	| Yellow of int
	| Green
	| Off

let r = Red
(*=> val r : traffic_ligt = Red *)

let y = Yellow 5
(*=> val y : traffic_ligt = Yellow 5 *)

let g = Green
(*=> val g : traffic_ligt = Green *)

let o = Off
(*=> val o : traffic_ligt = Off *)
