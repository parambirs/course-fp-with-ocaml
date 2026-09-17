(* 
Path-complete is not correct

Glass-box testing has a blind spot: tests derived from the implementation
confirm that the code does what the code does. 

Consider the laziest possible `max3`:
*)
let bad_max3 x y z = x
let _ = bad_max3 9 4 2 
(*=> - : int = 9 *)

(* 
This implementation has exactly _one_ path, so the single test 
`bad_max3 9 4 2 = 9` is path-complete. Path-completeness measured against a
wrong implementation certifies the wrong implementation.

The cure is to keep both lenses. Black-box cases for `max3` would include
"maximum in each position", and `bad_max3 2 6 1 = 6` fails immediately.
*)
