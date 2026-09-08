(* 
Problem 19: enumerating all pairs
---------------------------------

A stream visits its elements one after another, so it can only enumerate a 
_sequence_. Can it enumerate a _grid_: every pair `(i, j)` of non-negative 
integers, each appearing at some finite position? Yes, by walking the diagonals. 
Write

    nat_pairs : (int * int) stream

that enumerates the pairs in order of increasing `i + j`, and within each 
diagonal by increasing `i`: `(0,0)`, then `(0,1), (1,0)`, then 
`(0,2), (1,1), (2,0)`, and so on. Every pair appears at a finite index, which 
is what makes `int * int` (a "two-dimensional" infinity) streamable at all.
*)

(* 
Implement `nat_pairs`. A helper that walks one diagonal (fixed sum `s`, 
increasing `i`) and rolls over to the next diagonal is the clean way.
*)
type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let nat_pairs =
  let rec nat_pairs_from (x, y) = 
    let next = 
      if y = 0 then (0, x + 1)
      else (x + 1, y - 1)
    in
    Cons ((x, y), fun () -> nat_pairs_from next)
  in
  nat_pairs_from (0, 0)

(* reference solution *)
let nat_pairs =
  let rec diag s i =
    if i > s then
      diag (s + 1) 0 (* finished diagonal s; start s+1 *)
    else Cons ((i, s - i), fun () -> diag s (i + 1))
  in
  diag 0 0
