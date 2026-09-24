(* 
Watching the lifecycle
======================

This example deliberately removes all real file I/O. Its purpose is to isolate
the _lifecycle_ - open, use , close - so each failure is visible without
filenames, operating-system errors, or buffered input getting in the way. To
_see_ these bugs, we use a tiny stand-in for a file-handle. It prints each step,
and raises if you misuse it, modelling exactly the discipline the real 
`In_channel` API trusts you to keep:
*)

type handle = { mutable closed : bool }

let my_open () =
  print_endline "open";
  { closed = false }

let use h =
  if h.closed then failwith "use after close"
  else print_endline "use"

let my_close h =
  if h.closed then failwith "double close"
  else (
    print_endline "close";
    h.closed <- true)

(* 
The happy path: 
*)
let () =
  let h = my_open () in
  use h;
  my_close h
(*=> 
open
use
close *)

(* 
The danger is everywhere _off_ that path. If `use h` had raised, the `my_close h`
line would never run, leaking the handle. A second `my_close h` prints `close`
and then raises `double close`. A `use h` after `my_close h` raises `use after
close`. 

The compiler flags none of these; the three obligations are entirely on you.
*)
