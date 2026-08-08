(* 
Sometimes you want "a pair of ints", not "an int then another int". The classic 
example is a 2D point: it makes no sense to specialise `distance` by fixing the 
x-coordinate. The two coordinates are conceptually one thing.

For that case, OCaml has _tuples_. Take one argument that is a pair:
*)
let add_pair (x, y) = x + y
(*=> val add_pair : int * int -> int = <fun> *)

let _ = add_pair (3, 4)
(*=> - : int = 7 *)

(* 
The type `int * int -> int` reads "takes a pair of ints and returns an int".
There is only one argument.

The default in OCaml is curried. Tuples are reserved for cases where the bundling
is meaningful: a 2D point is `(x, y)`, a record's old-and-new value is 
`(before, after)`, a function returning multiple results uses a tuple. If you
ever catch yourself writing a function of `(int * int * int * int)` for a four-
parameter computation where the four are independent quantities, that is a smell:
it should probably be curried, or, better, a record with named fields.
*)

(*
The standard library has `fst` and `snd` for projecting the components of a pair,
and `fun (a, b) -> ...` patterns to destructure them. For larger tuples there is
no built-in projection; you destructure with patterns.
*)
