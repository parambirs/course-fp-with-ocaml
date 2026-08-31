(* 
Real programs often contain an action that must happen at most once: print a 
deprecation warning the first time an old function is called, initialise a cache
on first use, release a resource on the first cleanup and ignore repeats.

The shape behind all of these is a *one-shot*: a closure that does its work on
the first call and refuses thereafter. Mutation is the cleanest way to write one.
*)
let make_once () =
  let used = ref false in
  fun () ->
    if !used then None
    else begin
      used := true;
      Some "first call"
    end
(*=> val make_once : unit -> unit -> string option = <fun> *)

let f = make_once ()
(*=> val f : unit -> string option = <fun> *)

let _ = f ()
(*=> - : string option = Some "first call" *)

let _ = f ()
(*=> - : string option = None *)

let _ = f ()
(*=> - : string option = None *)

(* 
`make_once ()` allocates a fresh `used = ref false` and returns the inner 
`fun () -> ...`, which captures `used` (a *mutable cell* ).

The mutable state `used` is hidden inside the closure: there is no way to reach
it from the outside.

Each call to `make_once` produces a fresh, independent one-shot. 
*)

(* 
The pattern is *private mutable state inside a closure*. The state is invisible
to callers; they can only observe its effects through the function's behaviours.

This same pattern, scaled up, is how many imperative languages build *objects*:
and object is essentially a record of closures that share some private mutable
state. Smalltalk and JavaScript make the connection explicit.
*)
