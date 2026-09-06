(* 
Build a _functional queue_ (FIFO) using The classic two-stack trick.

A queue is a FIFO: you push onto one end and pop from the other. If you implement
it naively as a single list, _push_ and _pop_ can't both be O(1): one of them
has to walk to the far end. The trick is to keep _two_ lists, one for the front
(in normal order) and one for the back (in reverse order). `enqueue` conses onto
the back; `dequeue` pulls from the head of the front; when the front runs out,
we reverse the back to become the new front.

            front (pop here)        back (push here)
enqueue 1   []                      [1]
enqueue 2   []                      [2; 1]
enqueue 3   []                      [3; 2; 1]

dequeue     front is empty: reverse back onto front
            [1; 2; 3]               []
            pop the head, returns 1
            [2; 3]                  []

Both `enqueue` and `dequeue` are amortised O(1): `enqueue` is a single cons,
and each element is reversed onto the front only once in its lifetime.
*)

(* 
The raw implementation, with no signature attached.

The _invariant_ (a property the implementation maintains and the caller relies 
on) is: if there is anything in the queue, the front list is the oldest elements
in FIFO order, and the back list is the newest elements in _reverse_ order.

Equivalently, the conceptual queue is `front @ List.rev back`.
*)
type 'a queue = { front : 'a list; back : 'a list }

(* queue with both lists empty *)
let empty = { front = []; back = [] }

(* checks both lists *)
let is_empty q = q.front = [] && q.back = []
(*=> val is_empty : 'a queue -> bool = <fun> *)

(* adds x to the new end: it conses onto the back. This is O(1) *)
let enqueue x q = { q with back = x :: q.back }
(*=> val enqueue : 'a -> 'a queue -> 'a queue = <fun> *)

(* the third match case is where _amortised_ analysis kicks in. A single 
  `List.rev` is O(n), so in the worst case a single `dequeue` takes O(n). But
  each element is reversed _once_ in its lifetime in the queue. Over the total
  lifetime of the queue, each element pays O(1) of the reversal cost.
  _Amortised_, `dequeue` is O(1). Worst-case, it is O(n) *)
let rec dequeue q =
  match (q.front, q.back) with
  | [], [] -> None
  | x :: rest, _ -> Some (x, { q with front = rest })
  | [], back -> dequeue { front = List.rev back; back = [] }
(*=> val dequeue : 'a queue -> ('a * 'a queue) option = <fun> *)

let q = empty |> enqueue 1 |> enqueue 2 |> enqueue 3
(*=> val q : int queue = {front = []; back = [3; 2; 1]} *)

let _ = dequeue q
(*=> - : (int * int queue) option = Some (1, {front = [2; 3]; back = []}) *)
