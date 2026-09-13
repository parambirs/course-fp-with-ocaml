(* 
A functional heap

A _functional heap_ is an immutable key-value store: every update returns a new
heap.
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

(* 
The monad interface
*)
module type MONAD = sig
  type 'a t

  val return : 'a -> 'a t
  val ( let* ) : 'a t -> ('a -> 'b t) -> 'b t
end

(* 
A universal type

To store values of _different_ types in one heap, we need a single type they
can all be packed into. A _universal type_ provides a `pack`/`unpack` pair per
use site: `pack` injects a value, `unpack` recovers it (returning `None` if the
universal value was packed by a _different_ packer). 
*)
module Univ : sig
  type t
  type 'a packer = {
    pack : 'a -> t;
    unpack : t -> 'a option;
  }

  val mk : unit -> 'a packer
end = struct
  type t = exn
  type 'a packer = {
    pack : 'a -> t;
    unpack : t -> 'a option;
  }

  let mk : type a. unit -> a packer =
   fun () ->
    let module M = struct
      exception E of a
    end in
    {
      pack = (fun x -> M.E x);
      unpack = (function M.E x -> Some x | _ -> None);
    }
end
(* 
Each call to `Univ.mk ()` returns a fresh packer; a value packed by one packer
unpacks to `None` through any other.
*)

(* 
Type-level numbers and proofs

Peano numerals, length-indexed vector, and the `plus`/`mult`/`min` proof types.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

type (_, _, _) plus =
  | PlusZero : (z, 'n, 'n) plus
  | PlusSucc : ('m, 'n, 'o) plus -> ('m s, 'n, 'o s) plus

type (_, _, _) mult =
  | MultZero : (z, 'n, z) mult
  | MultSucc :
      ('n, 'p, 'o) plus * ('m, 'n, 'p) mult
      -> ('m s, 'n, 'o) mult

type (_, _, _) min =
  | MinZero1 : (z, 'n, z) min
  | MinZero2 : ('m, z, z) min
  | MinSucc : ('m, 'n, 'o) min -> ('m s, 'n s, 'o s) min
