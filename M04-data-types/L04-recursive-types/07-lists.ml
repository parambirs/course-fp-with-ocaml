(* 
Because `cons` prepends an element to an existing list, building a new list by
adding a head is cheap.
*)
let xs = [ 10; 20; 30 ]
(*=> val xs : int list = [10; 20; 30] *)

let ys = 0 :: xs
(* val ys : int list = [0; 10; 20; 30] *)

(* 
The new value *shares* its tail with `xs`: no copying happens. Lists are immutable,
so this sharing is safe. 

Now rebind `xs` to something completely different:
*)
let xs = [ 99; 99; 99 ]
let _ = ys
(*=> - : int list = [0; 10; 20; 30] *)

(* 
`ys` is still `[0; 10; 20; 30 ]`. The earlier `let ys = 0 :: xs` captured the
*value* `xs` was bound to at that moment (the list `[10; 20; 30]`), not the
*name* `xs`. Rebinding `xs` later does not change what `ys` points at. 
*)

(* 
The "sharing tails" property is important. 

Prepending is `O(1)`: allocate one cons cell, point its tail at the existing 
list, done. 

Appending to the *end* is `O(n)` because you have to walk to the end first to
find the empty list that needs replacing.

This is why OCaml programmers think of lists *head-first*: you grow them by
prepending, you walk them by stripping off the head.

If you find yourself constantly appending to the end of a list, you probably
want a different data structure (an array, a Queue, or a reversed list that
you reverse once at the end).
*)
