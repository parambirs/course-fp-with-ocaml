(* 
Problem 9: a doubly-linked-list node functor
--------------------------------------------

This problem combines Part 1 (mutable fields) with Part 2 (functors). A 
doubly-linked-list _node_ holds a value and mutable links to its neighbours. 
Implement the functor

    module MakeNode : functor (C : Showable) -> NODE with type content = C.t

for the signature

    module type NODE = sig
      type t
      type content
      val create        : content -> t
      val get_content   : t -> content
      val get_next      : t -> t option
      val get_prev      : t -> t option
      val set_next      : t -> t option -> unit
      val set_prev      : t -> t option -> unit
    end

`create c` makes a fresh node holding `c` with no neighbours. The `get_*` 
accessors read the fields; the `set_*` operations mutate the `next` / `prev` 
links in place. The neighbours are `t option` so a node at either end can record 
"no neighbour."
*)

module type Showable = sig
  type t

  val string_of_t : t -> string
end

module IntShowable : Showable with type t = int = struct
  type t = int

  let string_of_t = string_of_int
end

module type NODE = sig
  type t
  type content

  val create : content -> t
  val get_content : t -> content
  val get_next : t -> t option
  val get_prev : t -> t option
  val set_next : t -> t option -> unit
  val set_prev : t -> t option -> unit
end

(* Define the MakeNode functor here. Its result must satisfy NODE and
   expose the equation content = C.t so the tests can pass ints to it. *)
module MakeNode (C : Showable) : NODE with type content = C.t = struct
  type content = C.t
  type t = { 
    value : content; 
    mutable next : t option;
    mutable prev : t option; 
  }
  
  let create v = { value = v; next = None; prev = None }
  let get_content node = node.value
  let get_next node = node.next
  let get_prev node = node.prev
  let set_next node next_opt = node.next <- next_opt
  let set_prev node prev_opt = node.prev <- prev_opt
end
