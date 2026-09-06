(* 
We wrote `SetLite (E : ORDERED)`, a functor that builds a _set_ (membership 
only). Write `Bag (E : ORDERED)` instead: a _multiset_ that remembers how many 
times each element was added. `add x` increments `x`'s count; `count x` returns 
it (`0` if never added).

Define the `Bag` functor, including `add` and `count`. Use an association list 
pairing each distinct element with its current count.
*)
module type ORDERED = sig
  type t

  val compare : t -> t -> int
end

module Bag (E : ORDERED) = struct
  type elt = E.t  (* From parameter `E` *)
  type t = (elt * int) list   (* ascending, no duplicates *)

  let empty = []

  let rec add x = function
    | [] -> [ (x, 1) ]
    | (y, count) :: rest as ys -> 
        let c = E.compare x y in
        if c = 0 then (y, count + 1) :: rest
        else if c < 0 then (x, 1) :: ys
        else (y, count) :: add x rest

  let rec count x = function
    | [] -> 0
    | (y, n) :: rest -> 
        let c = E.compare x y in
        if c = 0 then n
        else if c < 0 then 0
        else count x rest
end

module Int_bag = Bag (struct
  type t = int

  let compare = Int.compare
end)

let b = 
  Int_bag.empty |> Int_bag.add 2 |> Int_bag.add 5 |> Int_bag.add 2
(*=> val b : (int * int) list = [(2, 2); (5, 1)] *)

let _ = Int_bag.count 2 b
(*=> - : int = 2 *)

let _ = Int_bag.count 99 b
(*=> - : int = 0 *)

(* reference solution - does not sort keys *)
module Bag (E : ORDERED) = struct
  type elt = E.t
  type t = (elt * int) list

  let empty = []

  let rec add x = function
    | [] -> [ (x, 1) ]
    | (y, c) :: rest ->
        if E.compare x y = 0 then (y, c + 1) :: rest
        else (y, c) :: add x rest

  let rec count x = function
    | [] -> 0
    | (y, c) :: rest ->
        if E.compare x y = 0 then c else count x rest
end

(* 
The point of the activity is that one functor argument (`ORDERED`) supports
many data structures: the same `compare` we used for a set drives a multiset,
a map, a priority queue, and so on.

Writing `Bag` as a functor (rather than fixing `elt = int`) means it works for
strings, dates, or any type you can order, exactly like `SetLite`.

Also, swapping in a balanced-tree representation later (instead of the current
association-list one) would not change its interface, which is the whole point
of sealing a module behind a signature.
*)
