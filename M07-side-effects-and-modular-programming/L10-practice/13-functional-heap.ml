(* 
Problem 13: a functional heap
-----------------------------

Not every "store" needs mutation. A _functional heap_ is an immutable key-value 
map that returns a _new_ map on every update, representing the store as a plain 
value. Implement the module `FHeap` satisfying

    module type FHEAP = sig
      type ('k, 'v) t
      val empty : ('k, 'v) t
      val set   : ('k, 'v) t -> 'k -> 'v -> ('k, 'v) t
      val get   : ('k, 'v) t -> 'k -> 'v option
    end

`empty` is the heap with no bindings. `set h k v` returns a heap that maps `k` 
to `v` and agrees with `h` everywhere else. `get h k` returns `Some v` if `k` is 
bound, `None` otherwise. A later `set` on a key shadows an earlier one.
*)

(* 
Implement `FHeap`. (An association list is the simplest backing store; you may 
use `List.assoc_opt`.)
*)
module type FHEAP = sig
  type ('k, 'v) t

  val empty : ('k, 'v) t
  val set : ('k, 'v) t -> 'k -> 'v -> ('k, 'v) t
  val get : ('k, 'v) t -> 'k -> 'v option
end

module FHeap : FHEAP = struct
  (* Replace these stub bodies with a real implementation. *)
  type ('k, 'v) t = ('k * 'v) list

  let empty = []

  let set h k v = (k, v) :: h
  
  let get h k = List.assoc_opt k h
end
