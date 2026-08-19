type token =
	| Int of int
	| Plus
	| Minus
	| Times
	| LParen
	| RParen

let is_operator = function
	| Plus | Minus | Times -> true
	| Int _ | LParen | RParen -> false
(*=> val is_operator : token -> bool = <fun> *)
