(* 
Part 1: monads
*)

(* 
Problem 1: `Ref_monad`

Implement a monad that simulates OCaml-style references holding one fixed value
type. The state threaded by the monad is a _counter_ (for handing out fresh
reference cells) paired with a functional heap. A `ref` is just the integer
index of its cell.
*)
module type FHEAP = sig
  type ('k, 'v) t

  val empty_heap : ('k, 'v) t
  val set : ('k, 'v) t -> 'k -> 'v -> ('k, 'v) t
  val get : ('k, 'v) t -> 'k -> 'v option
end

module FHeap : FHEAP = struct
  type ('k, 'v) t = 'k -> 'v option

  let empty_heap = fun _ -> None
  let set h k v = fun k' -> if k' = k then Some v else h k'
  let get h k = h k
end

module type MONAD = sig
  type 'a t

  val return : 'a -> 'a t
  val ( let* ) : 'a t -> ('a -> 'b t) -> 'b t
end

(* 
`mk_ref` allocates a fresh cell (bump the counter); `!` reads, `:=` writes;
`run_state` runs a computation from an empty heap and a zero counter.
*)
module type REF_MONAD = sig
  type value
  type ref

  include MONAD

  val mk_ref : value -> ref t
  val ( ! ) : ref -> value t
  val ( := ) : ref -> value -> unit t
  val run_state : 'a t -> 'a
end

module Ref_monad (V : sig
  type t
end) : REF_MONAD with type value = V.t = struct
  type value = V.t
  type ref = int

  type 'a t =
    int * (int, value) FHeap.t ->
    int * (int, value) FHeap.t * 'a

  let return x = fun (c, h) -> (c, h, x)
  let ( let* ) m f = 
    fun s -> 
      let (c, h, a) = m s in (f a) (c, h)
  let mk_ref v = 
    fun (c, h) -> (c + 1, FHeap.set h c v, c)
  let ( ! ) r = 
    fun (c, h) -> (c, h, Option.get (FHeap.get h r))
  let ( := ) r v = 
    fun (c, h) -> (c, FHeap.set h r v, ())
  let run_state m = 
    let (_, _, a) = m (0, FHeap.empty_heap) in a
end

(* 
`'a t` is a state-transforming function over `(counter, heap)`, exactly the 
state monad with a richer state. `return` leaves the state alone. `let*` threads 
the state from one step into the next. `mk_ref` allocates at the current counter 
and bumps it (the gensym idea, giving _generative_ references). `!` and `:=` 
read and write the heap at a cell's index.
*)
