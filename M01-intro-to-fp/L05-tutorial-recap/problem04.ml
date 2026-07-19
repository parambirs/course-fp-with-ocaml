(* Suppose temperatures come in from a sensor in Kelvin, and you want to apply
the comfort check. One way is to define a new function that bridges the two. *)

let kelvin_of_celsius c = c +. 273.15
let celsius_of_kelvin k = k -. 273.15
let is_comfortable c = c >= 15.0 && c <= 30.0

let is_comfortable_kelvin k =
	is_comfortable (celsius_of_kelvin k)
(*=> val is_comfortable_kelvin : float -> bool = <fun> *)

let _ = is_comfortable_kelvin 295.15 (* 22 °C *)
(*=> - : bool = true *)

(* The point of this problem is that `is_comfortable_kelvin` introduces _no
new logic_. It is built by _applying_ `is_comfortable` to the _result_ of
`celsius_of_kelvin`. This is what people mean by "function composition": 
building larger functions from smaller ones by feeding outputs to inputs. *)
