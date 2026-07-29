(* 
You can write `if cond then expr` with no `else`. The omitted `else` is treated
as `else ()`, the unit value. So `expr` must have type `unit`.
*)
let warn_if_negative x =
	if x < 0 then print_endline "warning: negative"
(*=> val warn_if_negative : int -> unit = <fun> *)

(* 
Use one-armed `if` only for side effects (printing, mutating). For computing a 
value, you need both branches.
*)
