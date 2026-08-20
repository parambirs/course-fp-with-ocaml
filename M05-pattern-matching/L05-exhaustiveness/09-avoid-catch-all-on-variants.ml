(* 
A `_` on a variant silently swallows new constructors. The general recommendation
follows:
	
	On variant types, prefer to avoid the catch-all pattern

Enumerate every constructor, or group them with an or-pattern.
*)

(* 
Instead of:
*)
type traffic_light = Red | Yellow | Green

let is_red = function
	| Red -> true
	| _ -> false

(* 
prefer an or-pattern that names every other constructor:
*)
let is_red = function
	| Red -> true
	| Yellow | Green -> false

(* 
Now, if you add `FlashingRed`, the compiler warns you and you make a conscious
choice about which side of the split it belongs on.

The rule: _on variant types, enumerate the cases explicitly_. Save the wildcard
for `int`, `string`, and other types where enumeration is impossible.
*)
