(* 
Write `traffic_action : string -> string` that returns:

- "stop" when the input is "red",
- "slow" when the input is "yellow",
- "go" when the input is "green",
- "unknown signal" for anything else.

Use a `function` shorthand with literal patterns and a wildcard.
*)
let traffic_action = function
	| "red" -> "stop"
	| "yellow" -> "slow"
	| "green" -> "go"
	| _ -> "unknown signal"
(*=> val traffic_action : string -> string = <fun> *)
