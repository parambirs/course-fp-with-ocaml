(* 
Reading function types: `->` is right-associative.
*)
let add x y = x + y
(*=> val add : int -> int -> int = <fun> *)

(* 
`int -> int -> int` parses as `int -> (int -> int)`: a function that takes an
`int` and returns a `(int -> int)` (which is itself a function from `int` to 
`int`). The right-associative reading matches currying: `add 3` is meaningful
(an `int -> int` function), because `add` is really a one-argument function 
returning a function.
*)
