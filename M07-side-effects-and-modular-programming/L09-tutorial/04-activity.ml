(* 
Add `length : 'a t -> int` to the queue. Update the signature. What does the 
compiler require?

Both the signature and the struct need updating. The starter has the unsealed 
version; your job is to add `length` everywhere.
*)
module type QUEUE = sig
  type 'a t

  val empty : 'a t
  val is_empty : 'a t -> bool
  val enqueue : 'a -> 'a t -> 'a t
  val dequeue : 'a t -> ('a * 'a t) option
  val length : 'a t -> int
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
    | [], back ->
        dequeue { front = List.rev back; back = [] }

  let length q = List.length q.front + List.length q.back
end

let queue_length _q : int = Queue.length _q
(*=> val queue_length : 'a Queue.t -> int = <fun> *)

let q =
  Queue.empty |> Queue.enqueue 1 |> Queue.enqueue 2
  |> Queue.enqueue 3
(*=> val q : int Queue.t = <abstr> *)

let _ = queue_length q
(*=> - : int = 3 *)

(* 
The compiler enforces both sides:
- Signature lists `length`; implementation provides it.
- Forget `length` in the module -> `Signature mismatch: missing value 'length'`.
- Forget `length` in the signature -> it's inaccessible from outside.

The implementation `length q = List.length q.front + List.length q.back` is
itself O(n). For a queue that you query often, you might cache the length in a
third field of the record, updated by each `enqueue` and `dequeue`. The signature
would not change; only the implementation would. This is the kind of optimisation
the abstract type lets you do silently.
*)
