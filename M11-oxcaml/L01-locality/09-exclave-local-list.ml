type point = { x : float; y : float }

let translate (p @ local) (dx : float) (dy : float) : point @ local =
  exclave_ {x = p.x +. dx; y = p.y +. dy }

(* 
Building a local list with `exclave_`
-------------------------------------

`exclave_` is not only for single records. Because each `exclave_` allocates in
the _caller's_ region, a recursive function can build a whole new data structure
there, one cons cell at a time.

The locality axis extends through data structures: a `point list @ local` is a 
list whose cons cells _and_ whose points are all in the current region. You can
iterate over one without escape:
*)
let rec sum_xs (lst : point list @ local) : float =
  match lst with
  | [] -> 0.0
  | p :: rest -> p.x +. sum_xs rest

(* 
And you can _build_ a new local list. 
*)
let rec translate_polyline
    (poly : point list @ local) dx dy : point list @ local =
  match poly with
  | [] -> exclave_ []
  | p :: rest ->
      exclave_ (translate p dx dy :: translate_polyline rest dx dy)
(*=> val translate_polyline :
  point list @ local -> float -> float -> point list @ local = <fun> *)

(* 
In vanilla OCaml, mapping `translate` across an `n`-point list allocates `n`
new cons cells and `n` new points on the heap, for `2n` allocations. With local
lists and `exclave_`, the _same shape_ of code allocates the whole new list in
the **caller's** region: no GC traffic.

The recursive structure is what makes that work: each `exclave_` ends _this_
frame's region and runs its body in the parent's region; the recursive call on
`rest` then ends its own region and lands in _its_ parent, which is the same
one. The whole spine collapses into a single outermost region, the caller of the
top-level `translate_polyline`.
*)
