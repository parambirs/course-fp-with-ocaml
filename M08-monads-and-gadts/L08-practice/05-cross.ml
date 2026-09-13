(* 
Problem 5: `cross`

The cross product of a length-`m` vector with a length-`n` vector has length 
`m * n`. It uses `cross_v_l` and `append`, and takes a `mult` proof.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

type (_, _, _) plus =
  | PlusZero : (z, 'n, 'n) plus
  | PlusSucc : ('m, 'n, 'o) plus -> ('m s, 'n, 'o s) plus

type (_, _, _) mult =
  | MultZero : (z, 'n, z) mult
  | MultSucc :
      ('n, 'p, 'o) plus * ('m, 'n, 'p) mult
      -> ('m s, 'n, 'o) mult

let rec cross_v_l : type n.
    'a -> ('b, n) vec -> ('a * 'b, n) vec =
 fun a v -> 
  match v with
  | Nil -> Nil
  | Cons (b, rest) -> Cons ((a, b), cross_v_l a rest)

let rec append : type m n o.
  (m, n, o) plus -> ('a, m) vec -> ('a, n) vec -> ('a, o) vec =
  fun p l1 l2 -> match p, l1 with
  | PlusZero, Nil             -> l2
  | PlusSucc p', Cons (x, xs) -> Cons (x, append p' xs l2)

(* 
Implement `cross`. (Hint: for `Cons (x, xs)`, pair `x` with all of `l2` via 
`cross_v_l`, then `append` that to the recursive `cross`. The `mult` proof 
carries a `plus` proof for that append. 
*)

let rec cross : type m n o.
    (m, n, o) mult ->
    ('a, m) vec ->
    ('b, n) vec ->
    ('a * 'b, o) vec =
  fun p l1 l2 -> 
    match p, l1 with
    | MultZero, _ -> Nil
    | MultSucc (s, p'), Cons (x, xs) -> 
        append s (cross_v_l x l2) (cross p' xs l2) 

(* Reference solution *)
let rec cross : type m n o.
  (m, n, o) mult -> ('a, m) vec -> ('b, n) vec -> ('a * 'b, o) vec =
  fun p l1 l2 -> match p, l1 with
  | MultZero, Nil -> Nil
  | MultSucc (pl, pm), Cons (x, xs) ->
      append pl (cross_v_l x l2) (cross pm xs l2)

(* 
`MultZero (0 * n = 0)` gives the empty result. `MultSucc (pl, pm)` unpacks the 
proof that `(m+1) * n = o` into `pm : m * n = p` and `pl : n + p = o`; the body 
builds `cross_v_l x l2` (length `n`) and `cross pm xs l2` (length `p`), then 
`append pl` joins them into a vector of length `o`.
*)
