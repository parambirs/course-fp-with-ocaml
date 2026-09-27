(* 
The `stack_` keyword forces an allocation onto the **stack** instead of the  
heap, at mode `local`; the compiler convinces itself the value does not escape,
or refuses to compile.
*)
type point = { x : float; y : float }

let distance (a @ local) (b @ local) =
  let dx = a.x -. b.x in
  let dy = a.y -. b.y in
  Float.sqrt (dx *. dx +. dy *. dy)
(*=> val distance : point @ local -> point @ local -> float = <fun> *)

(* 
The returned `float` is not marked local, so the answer escapes to the caller
cleanly. 
*)
let test_distance () =
  let a = stack_ { x = 0.0; y = 0.0 } in
  let b = stack_ { x = 3.0; y = 4.0 } in
  let d = distance a b in
  d
(*=> val test_distance : unit -> float = <fun> *)

let _ = test_distance ()
(* - : float = 5. *)

(* 
We bind `distance a b` to `d` and return `d`, rather than returning the call
result directly. The locality checker refuses a tail-position call whose
arguments are stack-allocated in the current region, because tail-call 
optimisation would otherwise let the callee outlive the arguments. Binding to a
local `d` first puts the call out of tail position; the stack frame (holding `a`
and `b`) survives until the call completes.

Both `point` records live on `test_distance`'s stack frame. The `stack_` keyword
forces the record to be allocated there. When `test_distance` returns, both
points evaporate with the frame, no GC involved. 
*)
