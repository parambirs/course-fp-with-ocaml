(* 
Aliasing: two names for one cell

Because a `ref` is a heap-allocated cell, you can have two names that refer to
_the same_ cell. Mutating through one name mutates what the other name sees.
*)
let x = ref 42
(*=> val x : int ref = {contents = 42} *)

let y = x   (* alias: same cell *)
(*=> val y : int ref = {contents = 42} *)

let () = x := 99

let _ = !x
(*=> - : int = 99 *)

let _ = !y
(*=> - : int = 99 *)

(* 
The `let y = x` did not copy the cell; it bound a new name to the same cell.

If you actually want two independent cells with the same initial value, you have
to create two cells:
*)
let x = ref 42
let y = ref 42
let () = x := 99

let _ = !x
(*=> - : int = 99 *)

let _ = !y
(*=> - : int = 42 *)

(* 
Each `ref 42` evaluation is a fresh allocation.
*)

(* 
This _aliasing_ is the source of much of the difficulty of imperative 
programming. Anywhere a `ref` (or any mutable value) escapes a function, there
is now a question of "who else has a handle on this cell, and what might they
do to it?".
*)
