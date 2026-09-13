(* 
Part 2: GADTs

These problems extend the length-indexed `vec`. Recall that `('a, 'n) vec` is a 
list of `'a`s whose length `'n` is a Peano numeral, and that `plus` / `mult` / 
`min` are proofs about those numerals.
*)

(* 
Problem 3: `cross_v_l`

Pairing a single value with every element of a vector does not change its length.

Implement `cross_v_l : 'a -> ('b, n) vec -> ('a * 'b, n) vec`, which pairs `v` 
with each element.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

let rec cross_v_l : type n.
    'a -> ('b, n) vec -> ('a * 'b, n) vec =
 fun a v -> 
  match v with
  | Nil -> Nil
  | Cons (b, rest) -> Cons ((a, b), cross_v_l a rest)
