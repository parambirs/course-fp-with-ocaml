(* 
Suppose now we want a queue parameterised by the _element type_, with a typed
printer attached. (Maybe we want a debugger view, or a logger that prints queue
contents). The element type can no longer be free: we need a way to turn an
element into a string.

The mechanism: a functor. We start by writing a signature describing what we
need from the element type.
*)

module type ELT = sig
  type t

  val to_string : t -> string
end

module Make (E : ELT) = struct
  type elt = E.t
  type t = { front : elt list; back : elt list }

  let empty = { front = []; back = [] }
  let is_empty q = q.front = [] && q.back = []
  let enqueue x q = { q with back = x :: q.back }
  
  let rec dequeue q =
    match (q.front, q.back) with
    | [], [] -> None
    | x :: rest, _ -> Some (x, { q with front = rest })
    | [], back -> dequeue { front = List.rev back; back = [] }

  let print q =
    let items = q.front @ List.rev q.back in
    print_endline
      ("["
      ^ String.concat ", " (List.map E.to_string items)
      ^ "]")
end

(* 
apply it to `int` and run:
*)
module IQ = Make (struct
  type t = int

  let to_string = string_of_int
end)

let q = 
  IQ.empty 
  |> IQ.enqueue 1 
  |> IQ.enqueue 2 
  |> IQ.enqueue 3
(*=> val q : IQ.t = {IQ.front = []; back = [3; 2; 1]} *)

let () = IQ.print q
(*=> [1, 2, 3] *)

(* 
The functor is _specialised once you apply it_: `IQ.elt` is exactly `int`. Trying
to enqueue a string into `IQ` is a type error caught at compile time, the same
way trying to add a string to an `int list`. But the _implementation_ of the
queue operations is written once.
*)

(* 
A string queue:
*)
module String_queue = Make (struct
  type t = string

  let to_string s = s
end)

let sq =
  String_queue.empty
  |> String_queue.enqueue "a"
  |> String_queue.enqueue "b"
(*=> val sq : String_queue.t = {String_queue.front = []; back = ["b"; "a"]} *)

let () = String_queue.print sq
(*=> [a, b] *)

(* 
This is exactly how `Map.Make`, `Set.Make`, and `Hashtbl.Make` in the standard
library work: one implementation, many specialised instantiations.
*)
