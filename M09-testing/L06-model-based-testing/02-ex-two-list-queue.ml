(* 
Concretely: we test a _two-list queue_ against a reference implementation built
from a single `int list`. 

The idea: keep two lists in mutable fields. `front` holds the elements about to
leave, oldest at the head; `back` holds the recent arrivals, newest at the head.
`enqueue` conses onto `back` (constant time). `dequeue` takes the head of `front`;
when `front` runs dry, it _reverses_ `back` into `front` and clears `back`. Each
element is moved at most once, so the cost is constant amortised.
*)
type queue = {
  mutable front : int list; (* next to leave, oldest first *)
  mutable back : int list;  (* arrivals, newest first *)
}

let create () = { front = []; back = [] }
let enqueue q x = q.back <- x :: q.back

let dequeue q =
  match q.front with
  | x :: rest ->
      q.front <- rest;
      Some x
  | [] -> (
      match List.rev q.back with
      | [] -> None
      | x :: rest ->
          q.front <- rest;
          q.back <- [];
          Some x)

let size q = List.length q.front + List.length q.back

(* 
The reference implementation (`m_` for _model_) looks like this:
*)
type model = 
  int list ref  (* head of the list = front of the queue *)

let m_create () : model = ref []

let m_enqueue q x = q := !q @ [ x ]

let m_dequeue q =
  match !q with
  | [] -> None
  | x :: rest -> 
      q := rest;
      Some x

let m_size q = List.length !q

(* 
The reference does not need to be fast, it does not need to scale, it only needs
to be unambiguously correct.

This is the heart of model-based testing: the reference is the spec, written in
code. Anything more complex than the reference is something to test _against_
the reference.
*)
