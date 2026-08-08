(* 
Termination: the thing that can go wrong. The following function type-checks; 
runs forever; stack overflows.
*)
let rec bad n = bad (n + 1)
(*=> val bad : int -> 'a = <fun> *)

(* 
For termination, the discipline is: every recursive call must move _closer_ to 
a base case, by some measure.
- `factorial (n - 1)` is closer to `0` than `factorial n` (for n >= 0)
- `length rest` is shorter than `length xs`

Whenever you write a recursive call, ask: by what measure is the argument smaller?
If you cannot give a clear answer, the function might not terminate.

The compiler will not check this for you. You are responsible. 
*)

