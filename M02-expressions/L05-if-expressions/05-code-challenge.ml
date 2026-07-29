(* 
Define `max3 : int -> int -> int -> int` that returns the largest of three 
integers. Use only nested `if/else`; do not call any library function.
*)
let max3 a b c =
	if a > b then
		if a > c then a else c
	else 
		if b > c then b else c
(*= val max3 : 'a -> 'a -> 'a -> 'a = <fun> *)
