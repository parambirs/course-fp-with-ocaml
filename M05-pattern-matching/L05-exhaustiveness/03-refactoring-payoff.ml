(* 
The reason exhaustiveness pays for itself many times over is _refactoring_.

Suppose you have a variant in a real codebase:
*)
type traffic_light = Red | Yellow | Green

(* 
and twelve different functions that pattern-match on it. Now a new requirement
comes in: add a fourth state, `FlashingRed`:
*)
type traffic_light = Red | Yellow | Green | FlashingRed

(* 
What happens? Every single `match` on `traffic_light` that did not have a wildcard
now emits warning 8. The compiler prints, for each one, the location and the 
missing case. Your job is to visit every flagged site and decide what to do for
`FlashingRed`.
*)
let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| Green -> "go"
(*=>
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: FlashingRed *)

let action = function
	| Red -> "stop"
	| Yellow -> "slow down"
	| Green -> "go"
	| FlashingRed -> "stop, then proceed with caution"
(*=> val action : traffic_light -> string = <fun> *)

(* 
This is the property that *justifies* using variants for finite kinds, even when
a string or an integer would feel easier. With strings (`light = "red"`, `light
= "yellow"`), the compiler has no idea what set of strings is valid; adding a
new value to that set is invisible to the type checker.

Once you internalise this, you will start to look at any code that branches on a
string and ask: _"should this be a variant?"_ The answer is almost always yes.
*)
