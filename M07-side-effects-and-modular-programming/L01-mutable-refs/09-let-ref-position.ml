(* 
Where you put `let ref` matters
*)
let dispense_broken () =
  let n = ref 0 in
  incr n;
  !n
(*=> val dispense_broken : unit -> int = <fun> *)

let _ = dispense_broken ()
(*=> - : int = 1 *)

let _ = dispense_broken ()
(*=> - : int = 1 *)

let _ = dispense_broken ()
(*=> - : int = 1 *)

(* 
Expected: 1, 2, 3. Actual: 1 every time.
*)

(* 
The fix is to hoise the `let n = ref 0` _out_ of the function so that the cell
is allocated once, when the function is defined, and the function value closes
over it:
*)
let dispense =
  let n = ref 0 in
  fun () ->
    incr n;
    !n
(*=> val dispense : unit -> int = <fun> *)

let _ = dispense ()
(*=> - : int = 1 *)

let _ = dispense ()
(*=> - : int = 2 *)

let _ = dispense ()
(*=> - : int = 3 *)

(* 
Now there is one cell, allocated at definition time, captured by the closure.
Successive calls hit the same cell.
*)