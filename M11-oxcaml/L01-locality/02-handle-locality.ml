type handle = { mutable closed : bool }

(* 
A stronger type system, one that tracks whether a value is allowed to escape, 
can reject `escaped := Some h` at compile time. This is that module, and 
**locality** is that guarantee.

The fix is one annotation: hand the callback the handle at mode `local`. A
`local` value can be used freely _within_ the callback, but the compiler forbids
it from escaping. The combinator's body is unchanged; `use` and `my_close` 
simply accept the handle `@ local`:
*)
let my_open () = print_endline "open"; { closed = false }

let use (h @ local) =
  if h.closed then failwith "use after close" 
  else print_endline "use"

let my_close (h @ local) =
  if h.closed then failwith "double close"
  else (print_endline "close"; h.closed <- true)

let fun_protect finally work =
  match work () with
  | x -> finally (); x
  | exception e -> finally (); raise e

let with_handle (f : handle @ local -> 'a) =
  let h = my_open () in
  fun_protect (fun () -> my_close h) (fun () -> f h)

(* 
The honest, in-scope client still type-checks and runs:
*)
let () = with_handle (fun h -> use h)
(*=>
open
use
close *)

(* 
The escaping client no longer compiles:
*)
let escaped : handle option ref = ref None

let () = with_handle (fun h -> escaped := Some h) 
(*=> 
Error: This value is "local" to the parent region
       but is expected to be "global"
         because it is contained (via constructor "Some") in the value at file "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M11-oxcaml/L01-locality/02-handle-locality.ml", line 46, characters 42-48
         which is expected to be "global". *)

(* 
The bug Module 10 could only catch at runtime, on the unlucky run, OxCaml catches
at compile time, on the program.
*)
