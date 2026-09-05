(* 
Make the tail a _function_ of type `unit -> 'a stream`, not a fully-built 
`'a stream`. Calling the function "forces" the tail; not calling it leaves the
rest of the structure unbuilt. This is the trick at the heart of streams.
*)
type 'a stream = Cons of 'a * (unit -> 'a stream)
(* 
A stream has a head (a value) and a _thunk_ for the tail (a zero-argument function
that, when called, returns the next stream node). There is no `Nil` constructor:
every stream is infinite. (You can add `Nil` if you want finite streams; we omit
it for simplicity).
*)
let rec zero_ones =
  Cons (0, fun () -> Cons (1, fun () -> zero_ones))
(*=> val zero_ones : int stream = Cons (0, <fun>) *)
(* 
The tail is a function value, displayed as `<fun>`; it has not been called yet. 
*)

(* 
Two small accessor functions. `hd` returns the head; `tl` _forces_ the thunk and
returns the next node.
*)
let hd (Cons (x, _)) = x
(*=> val hd : 'a stream -> 'a = <fun> *)

let tl (Cons (_, xs)) = xs ()
(*=> val tl : 'a stream -> 'a stream = <fun> *)

let _ = hd zero_ones
(*=> - : int = 0 *)

let _ = hd (tl zero_ones)
(*=> - : int = 1 *)
