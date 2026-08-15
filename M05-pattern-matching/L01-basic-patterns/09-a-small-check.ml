(* 
A common idiom: convert a "kind" represented as a string into a typed value, with
a default for unknown inputs:
*)
let parse_level = function
	| "debug" -> 0
	| "info" -> 1
	| "warn" -> 2
	| "error" -> 3
	| _ -> 1 (* default to info *)
(*=> val parse_level : string -> int = <fun> *)

let _ = parse_level "warn"
(*=> - : int = 2 *)

let _ = parse_level "verbose"
(*=> - : int = 1 *)
