(* 
Write `make_running_total : unit -> (int -> int)` that returns a closure. Each 
call to the closure adds its argument to a running total and returns the new 
total. Two calls to `make_running_total ()` must produce two independent 
accumulators.

    let add = make_running_total ()
    add 5    (* = 5  *)
    add 3    (* = 8  *)
    add 10   (* = 18 *)
*)

let make_running_total () = 
  let total = ref 0 in
  fun x -> 
    total := !total + x;
    !total
(*=> val make_running_total : unit -> int -> int = <fun> *)

let add = make_running_total ()
(*=> val add : int -> int = <fun> *)

let _ = add 5
(*=> - : int = 5 *)

let _ = add 3
(*=> - : int = 8 *)

let _ = add 10
(*=> - : int = 18 *)

let a = make_running_total ()
let b = make_running_total ()
let _ = a 1 (* = 1  *)
let _ = a 2 (* = 3  *)
let _ = a 3 (* = 6  *)
let _ = b 10 (* = 10 *)
let _ = b 20 (* = 30 *)
