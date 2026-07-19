let kelvin_of_celsius c = c +. 273.15
let celsius_of_kelvin k = k -. 273.15
let original = 36.6

let there_and_back =
	celsius_of_kelvin (kelvin_of_celsius original)

(*=>
val kelvin_of_celsius : float -> float = <fun>
val celsius_of_kelvin : float -> float = <fun>
val original : float = 36.6
val there_and_back : float = 36.6000000000000227
*)

(* The parentheses are needed in the composition pattern 
`celsius_of_kelvin (kelvin_of_celsius original)` because function application
is left-associative; without them, OCaml would try to apply `celsius_of_kelvin`
to `kelvin_of_celsius` (a function), then to `original`, which is not what 
we wanted. *)

(* The call-of-call pattern is fine for two functions but gets ugly fast. Later
we'll see the pipeline operator `|>` that lets you write
`original |> kelvin_of_celsius |> celsius_of_kelvin`, which reads left-to-right
like a Unix pipeline. *)


(* Float precision: Floats are stored with finite precision, and the round-trip
introduces a tiny rounding error in the last digits. *)
let _ = 0.1 +. 0.2
(*=> - : float = 0.300000000000000044 *)

(* It will be the same result in every language that uses IEEE 754 floats:
Python, JavaScript, Java, C, OCaml. The standard binary representation of `0.1`
is not exact (`0.1` has a non-terminating binary expansion, like `1/3` has a
non-terminating decimal expansion). The rounding error per operation is bounded
by _machine epsilon_: for double-precision floats this is 2^-52 i.e. around
2.2x10^-16 (relative error). It is tiny in isolation but can compound over
long computations. *)

(* The practical takeaway: do not compare floats with `=` when the floats come
from arithmetic. Compare them with a tolerance. The threshold is somewhat
arbitrary; the right threshold depends on the magnitudes involved. You can 
tighten or loosen it for the computation at hand. *)
let close a b = abs_float (a -. b) < 1e-9
(*=> val close : float -> float -> bool = <fun> *)

let _ = close there_and_back original
(*=> - : bool = true *)
