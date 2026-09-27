type point = { x : float; y : float }

let translate (p @ local) (dx : float) (dy : float) : point @ local =
  exclave_ {x = p.x +. dx; y = p.y +. dy }

let[@zero_alloc] [@inline never] rec translate_polyline
    (poly : point list @ local) dx dy : point list @ local =
  match poly with
  | [] -> exclave_ []
  | p :: rest ->
      exclave_ (translate p dx dy :: translate_polyline rest dx dy)

(* 
`translate_polyline` allocates nothing
--------------------------------------

The local-list builder from the `exclave_` section passes `[@zero_alloc]` as
written, with no `float#` needed. It never returns a bare `float`: the
coordinates only ever fill the fields of local point records, and every cons
cell and translated point lives in the caller's region.

Nothing reaches the heap, so the proof goes through.
*)

(*=> 
> ocamlopt 13-translate-polyline-no-alloc.ml  *)
