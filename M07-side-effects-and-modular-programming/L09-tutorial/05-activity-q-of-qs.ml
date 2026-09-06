(* 
The element type of `'a Queue.t` is unconstrained, so `'a` can be _any_ type, 
including another queue. Instantiate a queue of queues of integers, type 
`int Queue.t Queue.t`, with two inner queues, then reach in: dequeue the first 
inner queue, and dequeue its first element.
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

let q1 = Queue.empty |> Queue.enqueue 1 |> Queue.enqueue 2
let q2 = Queue.empty |> Queue.enqueue 3 |> Queue.enqueue 4

let qq = Queue.empty |> Queue.enqueue q1 |> Queue.enqueue q2
(*=> val qq : int Queue.t Queue.t = <abstr> *)

let first_elt = 
  match Queue.dequeue qq with
  | None -> None
  | Some (q, _) -> 
      match Queue.dequeue q with
      | None -> None
      | Some (x, _) -> Some x
(*=> - : int option = Some 1 *)
