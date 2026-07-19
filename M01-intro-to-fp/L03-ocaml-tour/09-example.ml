let kelvin_of_celsius c = c +. 273.15
(*=> val kelvin_of_celsius : float -> float = <fun> *)

let celsius_of_kelvin k = k -. 273.15
(*=> val celsius_of_kelvin : float -> float = <fun> *)

let boiling_kelvin = kelvin_of_celsius 100.0
(*=> val boiling_kelvin : float = 373.15 *)

let back_to_celsius = celsius_of_kelvin boiling_kelvin
(*=> val back_to_celsius : float = 100. *)


(* Q. What does the toplevel print for `let pi = 3.14`? *)
(*=> val pi : float = 3.14 *)


(* Q. Define a function `fahrenheit_of_celsius : float -> float` that converts
Celsius to Fahrenheit using the formula F = C * 9/5 + 32. Watch the operators:
you are working with floats. *)
(* let fahrenheit_of_celsius c = failwith "not implemented" *)
let fahrenheit_of_celsius c = c *. (9. /. 5.) +. 32.
(* val fahrenheit_of_celsius : float -> float = <fun> *)
let _ = fahrenheit_of_celsius 100.
(* - : float = 212. *)
