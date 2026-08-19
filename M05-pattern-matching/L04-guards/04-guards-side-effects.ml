(* 
A guard is just an expression, and an expression can have side effects. Resist
the urge.
*)
let sign = function
	| n
		when Printf.printf "checking n > 0\n";
				 n > 0 ->
			"positive"
	| n
		when Printf.printf "checking n < 0\n";
				 n < 0 ->
			"negative"
	| _ -> "zero"
(*=> val sign : int -> string = <fun> *)

let _ = sign 0
(*=>
checking n > 0
checking n < 0
- : string = "zero" *)

(* 
If the guards had been pure boolean tests, that re-evaluation would be invisible.
With prints in them, the order and count of calls become an observable mess that
depends on the value, the clause ordering, and the compiler's matrix decomposition.

The discipline: guards should be _pure_, i.e., return a `bool` without observable
side effects. If you need a side effect, sequence it before the `match` or 
inside the right-hand side.
*)
