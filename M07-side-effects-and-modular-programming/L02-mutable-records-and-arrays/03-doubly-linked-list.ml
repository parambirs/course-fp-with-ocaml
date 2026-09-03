(* 
Mutable record fields earn their keep when a single update has to be visible
through several pointers. The canonical example is a _doubly-linked list-: each
node points to its successor *and* its predecessor, so insertion and deletion
at the middle of the list takes O(1) once you have a handle on the node.
*)
type 'a node = {
  value: 'a;
  mutable next : 'a node option;
  mutable prev : 'a node option;
}

type 'a dllist = 'a node option ref

(* 
The `node` type combines both kinds of mutation: mutable fields *inside* the
node, and a `ref` for the overall handle.
*)

(* 
The empty list is a fresh `ref` of `None`.
*)
let create () : 'a dllist = ref None
(*=> val create : unit -> 'a dllist = <fun> *)

(* 
`insert_first` adds a new node at the front; because the list is doubly linked,
the new node has to be hooked up _and_ the old head (if there was one) has to 
learn that it has a new predecessor.
*)
let insert_first (t : 'a dllist) v =
  let n = { value = v; prev = None; next = !t } in
  (match !t with
  | Some old_head -> old_head.prev <- Some n
  | None -> ());
  t := Some n;
  n
(*=> val insert_first : 'a dllist -> 'a -> 'a node = <fun> *)

(* 
Walking the list is a normal recursion over the `option` chain, producing side
effects on each value:
*)
let iter (t : 'a dllist) f =
  let rec walk = function
  | None -> ()
  | Some node ->
      f node.value;
      walk node.next
  in
  walk !t
(* val iter : 'a dllist -> ('a -> 'b) -> unit = <fun> *)

(* 
A short demo, inserting 3 then 2 then 1 (so the list reads 1, 2, 3, head-to-tail)
*)
let l = create()
(*=> val l : '_weak1 dllist = {contents = None} *)

let _ = insert_first l 3
(*=> - : int node = {value = 3; next = None; prev = None} *)

let _ = insert_first l 2
(*=> - : int node =
{value = 2; next = Some {value = 3; next = None; prev = Some <cycle>};
 prev = None} *)

(* 
The `<cycle>` is the toplevel's way of saying "this points back somewhere we have
already printed".

Cyclic values are exactly the kind of thing that immutable construction cannot
produce (the values do not exist yet to refer to each other); the mutable fields
are what let us tie the knot.
*)

let _ = insert_first l 1
(*=> - : int node =
{value = 1;
 next =
  Some
   {value = 2; next = Some {value = 3; next = None; prev = Some <cycle>};
    prev = Some <cycle>};
 prev = None} *)

let () =
  iter l (fun x ->
      print_int x;
      print_string " ")
let () = print_newline ()
(*=> 1 2 3  *)



