(* 
OCaml functions always return _one_ value. But that value can be a tuple, which
is the standard way to return multiple results.
*)
let divmod a b = (a / b, a mod b)
(*=> val divmod : int -> int -> int * int = <fun> *)

let _ = divmod 17 5
(*=> - : int * int = (3, 2) *)

(* 
The function returns a pair `(quotient, remainder)`. The caller destructures: 
*)
let q, r = divmod 17 5
(*=>
val q : int = 3
val r : int = 2  
*)

let _ = q + r
(*=> - : int = 5 *)
