(* 
Problem 10: a doubly-linked-list functor
----------------------------------------

Build the list itself _on top of_ the node from Problem 9: a functor

    module MakeList : functor (N : NODE) -> DLL with type content = N.content

for the signature

    module type DLL = sig
      type t
      type content
      val create       : unit -> t
      val is_empty     : t -> bool
      val insert_first : t -> content -> unit
      val to_list      : t -> content list
    end

A list holds a mutable reference to its head node. `create ()` makes an empty 
list. `insert_first l c` makes a new node for `c`, links it in front of the 
current head (updating the old head's `prev`), and makes it the new head. 
`to_list l` walks the chain via `get_next` and returns the contents head-to-tail. 
(The starter cell already provides a working `MakeNode` for you to build on.)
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

module MakeNode (C : Showable) : NODE with type content = C.t = struct
  type content = C.t

  type t = { 
    value : content; 
    mutable next : t option;
    mutable prev : t option; 
  }
  
  let create v = { value = v; next = None; prev = None }
  let get_content n = n.value
  let get_next n = n.next
  let get_prev n = n.prev
  let set_next n m = n.next <- m
  let set_prev n m = n.prev <- m
end

module IntNode = MakeNode (IntShowable)

module type DLL = sig
  type t
  type content

  val create : unit -> t
  val is_empty : t -> bool
  val insert_first : t -> content -> unit
  val to_list : t -> content list
end

module MakeList (N : NODE) : DLL with type content = N.content = struct
  (* Implement the list here. *)
  type content = N.content
  
  type t = {
    mutable head : N.t option
  }

  let create () = { head = None }
  
  let is_empty dll = dll.head = None
  
  let insert_first dll v = 
    match dll.head with
    | None -> dll.head <- Some (N.create v)
    | Some ph -> 
        let new_node = N.create v in
        N.set_next new_node dll.head;
        N.set_prev ph (Some new_node);
        dll.head <- Some new_node
  
  let to_list dll = 
    let rec node_to_list = function
      | None -> []
      | Some node -> N.get_content node :: (node_to_list (N.get_next node))
    in
    match dll.head with
    | None -> []
    | Some _ -> node_to_list dll.head
end

(* reference solution *)
module MakeList (N : NODE) :
  DLL with type content = N.content = struct
  type content = N.content
  type t = { mutable head : N.t option }

  let create () = { head = None }
  let is_empty l = l.head = None

  let insert_first l c =
    let n = N.create c in
    (match l.head with
    | None -> ()
    | Some h ->
        N.set_next n (Some h);
        N.set_prev h (Some n));
    l.head <- Some n

  let to_list l =
    let rec go = function
      | None -> []
      | Some n -> N.get_content n :: go (N.get_next n)
    in
    go l.head
end
