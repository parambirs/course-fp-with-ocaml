(*
The property that a pure function call can be replaced by its result
without changing the meaning of the surrounding program, is called
"referential transparency"
*)

let double x = x + x
(*=> val double : int -> int = <fun> *)

let total = double 21 + double 21
(*=> val total : int = 84 *)

(* same as *)
let total = 42 + 42
(*=> val total : int = 84 *)

(* same as *)
let total = 84
(*=> val total : int = 84 *)
