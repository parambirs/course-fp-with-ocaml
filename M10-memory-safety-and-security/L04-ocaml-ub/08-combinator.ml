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
The combinator
==============

OCaml's idiom for resources is _higher-order-function scoping_: instead of 
handing you `open` and `close` separately, you wrap the acquire/use/release in
a _combinator_. The building block is a function that runs some `work`, then
runs a `finally` cleanup on the way out, whether `work` returns or raises.

We can define it ourselves with `match ... with exception`:
*)
let fun_protect finally work =
  match work () with
  | x ->
      finally ();
      x
  | exception e ->
      finally ();
      raise e

(* 
The `|x ->` arm runs after a normal return; the `| exception e ->` arm runs if
`work ()` raised, running the cleanup and re-raising. Either way `finally` runs
_exactly once_. 

Now `with_handle` is a one-liner: open, hand the handle to `f`, and let 
`fun_protect` close it on every exit path.
*)
let with_handle f =
  let h = my_open () in
  fun_protect (fun () -> my_close h) (fun () -> f h)

(* 
`my_close` runs exactly once, on both the normal and the exceptional path.

The standard library ships this same combinator; `In_channel.with_open_text` is
the file-specific version, opening a channel and closing it on the way out.
*)

(* 
The payoff: `close` runs even when the callback raises:
*)
let () = with_handle (fun h -> use h) (*=> open, use, close *)

let () = 
  try
    with_handle (fun h ->
      use h;
      failwith "boom")
  with Failure _ -> ()  (*=> open, use, close *)

(* 
All three bugs gone:
- Leak: close runs on every exit, including exceptions.
- Double-close: you never call close; the combinator does, once.
- Use-after-close: the handle is out of scope after the callback.
*)
