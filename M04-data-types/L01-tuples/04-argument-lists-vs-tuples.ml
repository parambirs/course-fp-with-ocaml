let add_curried x y = x + y
(*=> val add_curried : int -> int -> int = <fun> *)

let add_tupled (x, y) = x + y
(*=> val add_tupled : int * int -> int = <fun> *)

let _ = add_curried 3 4
(*=> - : int = 7 *)

let _ = add_tupled (3, 4)
(*=> - : int = 7 *)

(* 
`add_curried` takes _two_ arguments, applied one at a time. It can be partially
applied `add_curried 3` is a meaningful value of type `int -> int`.

`add_tupled` takes _one_ argument, which happens to be a pair. It cannot be
partially applied to the first component; the whole pair must be supplied at
once.
*)

(* 
The idiomatic rule: use curried arguments (`f x y`) by default, because they
allow partial application and read more naturally in the higher-order style.
Use a tuple argument only when the two values _genuinely belong together as
one unit_ (a coordinate pair, a key-value entry) and never make sense in isolation.
*)
