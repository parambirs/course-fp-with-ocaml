2 + (3 * 4)
(*=> - : int = 14 *)

(* Integer division using `/` and truncates, i.e., throws away any fractional part *)
17 / 5
(*=> - : int = 3 *)

(* mod operator gives the remainder. The identity `a = (a / b) * b + a mod b` 
holds whenever `b` is positive. *)
17 mod 5
(*=> - : int = 2 *)

(* For arbitrary precision, use the zarith package, not built-in int. *)

(* OCaml's `int` is a _machine integer_: on a 64-bit machine it is 63 bits
wide (not 64). The missing bit is used by the runtime to distinguish `int`
values from pointers, which is part of how the GC stays fast. The range is
about  ±4.6 × 10^18. *)
