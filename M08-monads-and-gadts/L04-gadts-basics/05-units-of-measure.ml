(* 
Units of measure: a typed temperature

A units bug that cost $125 million:
- In 1999, the Mars Climate Orbiter was lost to a units mix-up
  - One team used imperial units, the other metric; the two were combined as if
    identical

A GADT lets one program hold _several_ units at once yet refuse to mix them,
catching the bug _by construction_.

Types can make a units mix-up impossible. We tag a `float` with its unit by
declaring three marker types, `kelvin`, `celsius`, and `fahrenheit`. Different
constructor names let the compiler prove that these types are distinct.
*)
type kelvin = Kelvin_unit
type celsius = Celsius_unit
type fahrenheit = Fahrenheit_unit

type _ temp =
  | Kelvin : float -> kelvin temp
  | Celsius : float -> celsius temp
  | Fahrenheit : float -> fahrenheit temp

(* 
The three marker types are distinct _labels_ used only as indices. No value of
a marker type is stored in a temperature.

`Kelvin 300. : kelvin temp`, `Celsius 25. : celsius temp`: distinct types, though
each just holds a `float`.
*)

(* 
Now write addition so it can only ever combine temperatures of the _same_ unit:
*)
let add_temp : type u. u temp -> u temp -> u temp =
  fun a b ->
    match (a, b) with
    | Kelvin x, Kelvin y -> Kelvin (x +. y)
    | Celsius x, Celsius y -> Celsius (x +. y)
    | Fahrenheit x, Fahrenheit y -> Fahrenheit (x +. y)
(* 
Both arguments share the same unit `u`, so the only possible pairs are 
Kelvin/Kelvin, Celsius/Celsius, Fahrenheit/Fahrenheit: the three cases are
exhaustive.
*)

let _ = add_temp (Kelvin 20.) (Kelvin 30.)
(*=> - : kelvin temp = Kelvin 50. *)

let _ = add_temp (Kelvin 20.) (Celsius 12.)
(*=> 
Error: This constructor has type celsius temp
       but an expression was expected of type kelvin temp
       Type celsius is not compatible with type kelvin *)

(* 
Adding a kelvin to a celsius is a _compile_ error, though both are `float` 
underneath.

This use of indexed types also applies to currencies and tagged identifiers.
*)
