(* 
Of all the static checks the OCaml compiler performs, the one you will come to 
value most is *exhaustiveness*. The compiler looks at every `match` you write
and asks: "do these clauses cover every possible value of the matched type?". If
the answer is no, it warns you, and it tells you which case you missed.

It is the single biggest reason to prefer variants over ad-hoc encodings (strings,
integers, "magic numbers") for finite kinds. 
*)

(* 
A non-exhaustive match
*)
type traffic_light = Red | Yellow | Green

let action = function
	| Red -> "stop"
	| Green -> "go"
(*=> 
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: Yellow

val action : traffic_light -> string = <fun>
*)	

(* 
The fix is straightforward: add the missing clause
*)
let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| Green -> "go"
(*=> val action : traffic_light -> string = <fun> *)

(* 
The match now handles every possible `traffic_light`. Crucially, the compiler
has *proved* that this function is total: it will never raise `Match_failure` at
runtime, no matter what value of `traffic_light` you pass it.
*)
