(* 
Problem 4: `append`

Appending two vectors gives one whose length is the _sum_. Since OCaml's types 
cannot add, append takes a `plus` proof that `m + n = o` and returns an 
`('a, o)` vec.

Implement `append`. The proof and the first vector shrink in lock-step.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

type (_, _, _) plus =
  | PlusZero : (z, 'n, 'n) plus
  | PlusSucc : ('m, 'n, 'o) plus -> ('m s, 'n, 'o s) plus

let rec append : type m n o.
    (m, n, o) plus ->
    ('a, m) vec ->
    ('a, n) vec ->
    ('a, o) vec =
  fun p v1 v2 ->
    match p, v1, v2 with
    | PlusZero, Nil, _ -> v2
    | PlusSucc p', Cons (x, rest), _ -> Cons (x, append p' rest v2)

    
(* reference solution *)
let rec append : type m n o.
  (m, n, o) plus -> ('a, m) vec -> ('a, n) vec -> ('a, o) vec =
  fun p l1 l2 -> match p, l1 with
  | PlusZero, Nil             -> l2
  | PlusSucc p', Cons (x, xs) -> Cons (x, append p' xs l2)
