(*
Problem 4: gensym
-----------------
 
Write a _fresh-name generator_

    gensym : unit -> string

so that successive calls return `"x0"`, `"x1"`, `"x2"`, and so on: each call 
produces a name that has never been produced before. This is the trick a 
compiler uses to invent temporary variable names. The counter must be _private_: 
a caller can call `gensym` but cannot see or reset the count.

Implement `gensym`. Capture a `ref` counter in a closure (the private-state-in-a
-closure pattern from the references lecture).
*)
let gensym = 
  let next = ref (-1) in
  fun () -> 
    next := !next + 1;
    "x" ^ string_of_int !next

(* reference solution *)
let gensym =
  let counter = ref 0 in
  fun () ->
    let n = !counter in
    incr counter;
    "x" ^ string_of_int n
