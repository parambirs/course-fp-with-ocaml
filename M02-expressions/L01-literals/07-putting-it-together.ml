let password_strength len =
	if len < 8 then "weak"
	else if len < 12 then "ok"
	else if len < 16 then "good"
	else "strong"
(*=> val password_strength : int -> string = <fun>  *)

let _ = password_strength 14
(*=> - : string = "good" *)
