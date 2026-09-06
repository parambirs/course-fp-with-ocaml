(* 
In the previous code, the representation is exposed. A caller can construct a
record `{ front = [1; 2]; back = [3; 4] }` directly, possibly violating our
invariant. Even worse, a caller can come to _rely on_ the two-list shape, so 
that any future change to the representation breaks their code.

The fix: a signature with an abstract type.
*)

module type QUEUE = sig
  type 'a t

  val empty : 'a t
  val is_empty : 'a t -> bool
  val enqueue : 'a -> 'a t -> 'a t
  val dequeue : 'a t -> ('a * 'a t) option
end

module Queue : QUEUE = struct
  type 'a t = { front : 'a list; back : 'a list }

  let empty = { front = []; back = [] }
  let is_empty q = q.front = [] && q.back = []
  let enqueue x q = { q with back = x :: q.back }
  
  let rec dequeue q =
    match (q.front, q.back) with
    | [], [] -> None
    | x :: rest, _ -> Some (x, { q with front = rest })
    | [], back -> dequeue { front = List.rev back; back = [] }
end
(*=> module Queue : QUEUE *)

let q = 
  Queue.empty 
  |> Queue.enqueue 1 
  |> Queue.enqueue 2 
  |> Queue.enqueue 3
(*=> val q : int Queue.t = <abstr> *)

let _ = Queue.dequeue q
(*=> - : (int * int Queue.t) option = Some (1, <abstr>) *)
  
(* 
The dequeue now returns `<abstr>` in place of the record: from outside `Queue`,
the second component is an opaque `'a t`
*)

let _ = Queue.is_empty Queue.empty
(*=> - : bool = true *)

(* 
The type `'a t` is abstract: outside `Queue`, you cannot see that it is a 
two-list record.

Why hide the representation?
- Invariants: Our queue assumes `front` is the "front in normal order". If 
  callers could touch the record directly, they could violate that. Hiding the 
  representation enforces it.
- Change: If we later switch to a different implementation (a Dynarray, a linked
  structure), no caller breaks.
*)
