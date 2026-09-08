(* 
Problem 11: set algebra over an ordering
----------------------------------------

The functors lecture built a `Set.Make`-style functor whose output could only 
answer membership questions: `empty`, `add`, `mem`. A real set module also 
provides the set algebra: `intersection`, `difference`, `subset`. Extend the 
same sorted-list design with those. 
Given

    module type ORDERED = sig
      type t
      val compare : t -> t -> int
    end

implement

    module MakeSet : functor (O : ORDERED) -> SET with type elt = O.t

for

    module type SET = sig
      type elt
      type t
      val empty   : t
      val add     : elt -> t -> t
      val mem     : elt -> t -> bool
      val inter   : t -> t -> t      (* elements in both *)
      val diff    : t -> t -> t      (* in the first, not the second *)
      val subset  : t -> t -> bool   (* first contained in second? *)
      val to_list : t -> elt list    (* ascending, no duplicates *)
    end

The representation is a _sorted list with no duplicates_, and the starter 
already implements the membership part (`empty`, `add`, `mem`, `to_list`). Your 
job is `inter`, `diff`, and `subset`. _Both_ arguments satisfy the sorted 
invariant, so each operation can be a single synchronized walk down the two 
lists, comparing heads and advancing the smaller side (the merge pattern), 
rather than a nested loop that calls `mem` once per element.

Implement `inter`, `diff`, and `subset` in the functor `MakeSet`.
*)

module type ORDERED = sig
  type t

  val compare : t -> t -> int
end

module type SET = sig
  type elt
  type t

  val empty : t
  val add : elt -> t -> t
  val mem : elt -> t -> bool
  val inter : t -> t -> t
  val diff : t -> t -> t
  val subset : t -> t -> bool
  val to_list : t -> elt list
end

module MakeSet (O : ORDERED) : SET with type elt = O.t =
struct
  type elt = O.t
  type t = elt list (* sorted ascending, no duplicates *)

  let empty = []

  let rec mem x = function
    | [] -> false
    | y :: ys ->
        let c = O.compare x y in
        if c = 0 then true
        else if c < 0 then false
        else mem x ys

  let rec add x = function
    | [] -> [ x ]
    | y :: ys as l ->
        let c = O.compare x y in
        if c = 0 then l
        else if c < 0 then x :: l
        else y :: add x ys

  let to_list s = s

  (* Implement these with a synchronized walk on both lists. *)
  let rec inter s1 s2 = 
    match s1, s2 with
    | [], _ | _, [] -> empty
    | x :: xs, y :: ys -> 
        let cmp_res = O.compare x y in
        if cmp_res = 0 then x :: inter xs ys
        else if cmp_res > 0 then inter s1 ys
        else inter xs s2

  let rec diff s1 s2 =
    match s1, s2 with
    | [], _ -> empty
    | _, [] -> s1
    | x :: xs, y :: ys -> 
        let cmp_res = O.compare x y in
        if cmp_res = 0 then diff xs ys
        else if cmp_res > 0 then diff s1 ys
        else x :: (diff xs s2)
  
  let rec subset s1 s2 = 
    match s1, s2 with
    | _, [] -> false
    | [], _ -> true
    | x :: xs, y :: ys -> 
        let cmp_res = O.compare x y in
        if cmp_res = 0 then subset xs ys
        else if cmp_res < 0 then false
        else subset s1 ys
end

(* 
All three walk the two lists in lockstep. At each step, compare the heads, equal
heads mean a shared element (keep it for `inter`, drop it for `diff`, keep 
checking for `subset`); a smaller head on one side cannot appear on the other
side at all, because both lists are sorted. Each operation is therefore
O(|s1| + |s2|), the same shape as the merge step of merge sort. The naive
alternative, calling `mem` on `s2` once per element of `s1`, is O(|s1| * |s2|):
the sorted invariant is what buys the speedup. `subset` can answer `false` the
moment an element of `s1` proves smaller than every remaining element of `s2`.
*)
