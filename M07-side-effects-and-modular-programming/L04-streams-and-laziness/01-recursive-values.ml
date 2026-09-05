(* 
OCaml lets you write `let rec f x = ...` for recursive _functions_. `let rec`
works for _values_ too, as long as the recursive occurrence is hidden behind a
constructor.
*)
let rec ones = 1 :: ones
(*=> val ones : int list = [1; <cycle>] *)

(* 
The value is an infinite list whose tail is itself, represented at runtime by
a single cons cell that points back to itself. Even though the list is 
_conceptually infinite_, it uses _finite_ memory.
*)

let rec zero_ones = 0 :: 1 :: zero_ones
(*=> val zero_ones : int list = [0; 1; <cycle>] *)

(* 
This is a _cyclic_ list, not a stream. Any traversal will eventually loop. That
is enough for some uses (a circular buffer of fixed shape) but useless for most
others. 

Try to convert `zero_ones` to a string with `List.map string_of_int zero_ones`
and the call diverges: `List.map` is strict and walks the list, the list is
infinite, the call never returns.
*)
(* List.map string_of_int zero_ones  (* diverges, do not run *) *)
