(* 
The currying pattern scales to functions with any number of arguments. A three-
argument function is just a chain of three nested one-argument functions; you
can stop at any point and get back a partially-applied function.
*)
let between lo hi x = x >= lo && x <= hi
(*=> val between : 'a -> 'a -> 'a -> bool = <fun> *)

let in_human_range = between 0 150
(*=> val in_human_range : int -> bool = <fun> *)

let in_celsius_room = between 15.0 30.0
(*=> val in_celsius_room : float -> bool = <fun> *)

let _ = in_human_range 42
(*=> - : bool = true *)

let _ = in_celsius_room 22.5
(*=> - : bool = true *)

(* 
This is an illustration of the trade-off between _generality_ and _specificity_
in API design. The general _between_ is useful because it works on any ordered
type. The specialised predicates are useful because they take fewer arguments
at the call site and read more clearly. Currying lets you have both: one general
definition, many specialised closures.
*)
