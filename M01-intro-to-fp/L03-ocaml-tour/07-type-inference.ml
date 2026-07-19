(* OCaml's signature feature! The compiler works out the types of your
expressions and functions automatically; you do not have to write them down. *)

let add x y = x + y
(*=> val add : int -> int -> int = <fun> *)

(* `int -> int -> int` is the type of `add`: it takes two `int`s and returns
an `int`.
The notation `int -> int -> int` is read right-associatively: it is "function
from `int` to (function from `int` to `int`)" *)

(* 
OCaml has worked out that:
-- `x + y` uses integer addition, so both `x` and `y` must be `int`.
-- The result of `+` on ints is an `int`, so `add x y` is `int`
*)

let add_f x y = x +. y
(*=> val add_f : float -> float -> float = <fun> *)

(* `+.` constrains the arguments to be `float` *)

(* A useful pedagogical point: _the operator drives the inference_.  
`+` says int. 
`+.` says float.
`^` says string.
`&&` says bool.
`::` says list.
Each operator has a fixed type, and the rest of the inference falls out from there.

OCaml's type system has no "this could be either an int or a float, you decide"
notion. Every expression has exactly one type, determined by its operators.
*)
