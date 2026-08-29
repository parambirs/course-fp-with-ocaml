(* 
When `fold` is overkill

A non-trivial fold can be harder to read than the equivalent `map`/`filter` 
chain, because the reader has to decode the accumulator threading.

- Prefer `map` or `filter` when you can: they read better and signal intent
  more clearly
- Reach for `fold` when the answer isn't a list (a number, a record, a `Map`)
- Or when you need both summary and transformation in one pass.
*)

(* Both produce the same answer *)
let sum_squares_a xs =
  xs |> List.map (fun x -> x * x) |> List.fold_left (+) 0
(*=> val sum_squares_a : int list -> int = <fun> *)

let sum_squares_b xs =
  List.fold_left (fun acc x -> acc + (x * x)) 0 xs
(*=> val sum_squares_b : int list -> int = <fun> *)

let _ = sum_squares_a [ 1; 2; 3 ]
(*=> - : int = 14 *)

let _ = sum_squares_b [ 1; 2; 3 ]
(*=> - : int = 14 *)

(* 
- First: pipeline (map, then sum)
- Second: one fold
- First is clearer for small steps; second is more efficient (one pass)

For very long inputs or hot loops, the single-fold version may be measurably
faster. Profile before "optimising" by fusing operations; readability is worth
more than constant factors in most code.
*)
