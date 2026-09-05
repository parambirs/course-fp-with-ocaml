(* 
Memoization: compute on first call, save the answer, return the saved answer on
every subsequent call.
*)

(* 
A small helper for timing:
*)
let time_it f =
  let t0 = Sys.time () in
  let r = f () in
  let dt = (Sys.time () -. t0) *. 1000. in
  Printf.printf "  time = %.1f ms\n%!" dt;
  r
(*=> val time_it : (unit -> 'a) -> 'a = <fun> *)

(* 
`Sys.time ()` returns the _processor_ time the program has used so far, in
seconds (as a float). Processor time is not the wall clock, but for a single-
threaded pure computation the two track each other closely.

The `%!` in the format string flushes the output buffer so the timing line
appears immediately.
*)
