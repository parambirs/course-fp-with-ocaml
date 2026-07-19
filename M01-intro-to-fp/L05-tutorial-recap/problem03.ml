(* A _predicate_ is a function returning `bool`. *)

(* is a Celsius temperature in the comfortable range, somewhere between
15 and 30? *)
let is_comfortable c = c >= 15.0 && c <= 30.0
(*=> val is_comfortable : float -> bool = <fun> *)

let _ = is_comfortable 22.0
(*=> - : bool = true *)

let _ = is_comfortable 38.0
(*=> - : bool = false *)
