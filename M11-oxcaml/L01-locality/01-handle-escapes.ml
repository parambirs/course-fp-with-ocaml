(* 
The module 10 handle that escaped: a resource-safety bug it could not fix.

Recall the file-descriptor stand-in: a `handle` that must be closed exactly once,
with `open`, `use`, and `close` operations that raise on misuse:
*)
type handle = { mutable closed : bool }

let my_open () = print_endline "open"; { closed = false }

let use h =
  if h.closed then failwith "use after close" 
  else print_endline "use"

let my_close h =
  if h.closed then failwith "double close"
  else (print_endline "close"; h.closed <- true)

(* 
The Module 10 fix was a `with_handle` combinator, built from the `fun_protect`
cleanup combinator: it opens a handle, runs your code, and closes on the way
out, on both the normal and the exceptional path, so leak, double-close, and
use-after-close are discharged by construction:
*)
let fun_protect finally work =
  match work () with
  | x -> finally (); x
  | exception e -> finally (); raise e

let with_handle f =
  let h = my_open () in
  fun_protect (fun () -> my_close h) (fun () -> f h)

let () = with_handle (fun h -> use h)
(*=>
open
use
close *)

(* 
That guarantee held _as long as the handle stayed inside the callback_. Nothing
stopped a callback from stashing it in a longer-lived place, a global `ref`, say.
Then the handle _escapes_ its scope; `with_handle` still closes it on the way
out, and a later `use` reads a closed handle:
*)
let escaped = ref None

let () = with_handle (fun h -> escaped := Some h) 
(*=>
open
close *)

let () = 
  match !escaped with
  | Some h -> use h
  | None -> ()
(*=> 
Exception: Failure "use after close". *)

(* 
That is a _runtime_ failure. Runtime scoping cannot prevent this. A stronger
type system, one that tracks whether a value is allowed to escape, can reject
`escaped := Some h` at compile time. This is that module, and **locality** is
that guarantee.
*)
