let kelvin_of_celsius c = c +. 273.15
(*=> val kelvin_of_celsius : float -> float = <fun> *)

(* `kelvin_of_celsius` follows the OCaml community's naming convention for
unit conversions: `target_of_source`. E.g. `int_of_float`, `float_of_int`,
`string_of_int` etc. *)

let _ = kelvin_of_celsius 100.0
(*=> - : float = 373.15 *)