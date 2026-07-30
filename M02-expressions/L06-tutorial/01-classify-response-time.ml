(* 
A function that returns a label for an HTTP response time in milliseconds.
The classification: under 50ms is "instant", under 200ms is "fast", under
1000ms is "noticeable", anything else is "slow".
*)
let response_class ms =
	if ms < 50.0 then "instant"
	else if ms < 200.0 then "fast"
	else if ms < 1000.0 then "noticeable"
	else "slow"
(*=> val response_class : float -> string = <fun> *)

let _ = response_class 180.0
(*=> - : string = "fast" *)
