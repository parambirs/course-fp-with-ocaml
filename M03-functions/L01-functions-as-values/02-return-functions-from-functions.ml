(* 
Functions can be returned from other functions.
*)
let make_adder n = fun x -> x + n
(*=> val make_adder : int -> int -> int = <fun> *)

let plus_five = make_adder 5
(*=> val plus_five : int -> int = <fun> *)

let plus_ten = make_adder 10
(*=> val plus_ten : int -> int = <fun> *)

let _ = plus_five 3
(*=> - : int = 8 *)

let _ = plus_ten 3
(*=> - : int = 13 *)

(* 
`make_adder` has type `int -> (int -> int)`: it takes an `int` and returns a 
function from `int` to `int`. Each call to `make_adder` produces a fresh
function value.
*)
