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

let fun_protect finally work =
  match work () with
  | x ->
      finally ();
      x
  | exception e ->
      finally ();
      raise e

let with_handle f =
  let h = my_open () in
  fun_protect (fun () -> my_close h) (fun () -> f h)

(* 
You can still leak it
=====================

Nothing stops the callback from stashing the handle somewhere that outlives the
call: a global `ref`, say. The combinator still closes the handle on the way
out, as promised, but you are left holding a closed one:
*)
let escaped = ref None
let () = with_handle (fun h -> escaped := Some h) (*=> open, close *)

let () =
  match !escaped with
  | Some h ->
      use h   (*=> Exception: Failure "use after close" *)
  | None -> ()

(* 
The combinator did its job; the leak came from letting the handle _escape_ its
scope. Runtime scoping cannot prevent this. A stronger _type system_, one that
tracks whether a value is allowed to escape, can reject `escaped := Some h` at
compile time. That is the kind of guarantee a later module builds towards.
*)

(* 
Where it breaks down
--------------------

The escaping handle we just wrote is the simplest case the combinator cannot
cover; there are others. The combinator fits only when the resource's lifetime
nests inside one function call. 

- Handles that escape: a server accepts a socket and hands it to a worker pool, 
  so the socket must outlive the accept.
- Complex lifetimes: a buffer shared between two parallel readers, a connection
  pinned across a multi-call transaction, a lock taken in one function and 
  released in another.

The GC is not the fix: OCaml channels do install a finaliser as a safety net, but
finalisers are not prompt (the GC runs on memory pressure, not file-descriptor
pressure), unordered, and cannot report errors. They are a net, not the discipline.

A later module lifts this discipline into the type system. The compiler enforces
what you must remember to wrap today.
*)
