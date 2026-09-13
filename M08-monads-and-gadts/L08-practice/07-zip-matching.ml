(* 
Problem 7: `zip_matching`

The equal-length `zip` from the use-cases lecture rejects vectors of unequal 
length outright. To zip _unequal_ vectors, stopping at the shorter one, the 
result length is `min m n`; `zip_matching` takes a `min` proof.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

type (_, _, _) min =
  | MinZero1 : (z, 'n, z) min
  | MinZero2 : ('m, z, z) min
  | MinSucc : ('m, 'n, 'o) min -> ('m s, 'n s, 'o s) min

let rec zip : type n.
    ('a, n) vec -> ('b, n) vec -> ('a * 'b, n) vec =
  fun xs ys ->
    match (xs, ys) with
    | Nil, Nil -> Nil
    | Cons (x, xs), Cons (y, ys) -> Cons ((x, y), zip xs ys)

(* 
Implement `zip_matching`, matching the three cases of the `min` proof.
*)
let rec zip_matching : type m n o.
    (m, n, o) min ->
    ('a, m) vec ->
    ('b, n) vec ->
    ('a * 'b, o) vec =
 fun p l1 l2 -> 
  match p, l1, l2 with
  | MinZero1, _, _ -> Nil
  | MinZero2, _, _ -> Nil
  | MinSucc p', Cons (x, xs), Cons (y, ys) -> Cons((x, y), zip_matching p' xs ys)

(* reference solution *)
let rec zip_matching : type m n o.
  (m, n, o) min -> ('a, m) vec -> ('b, n) vec -> ('a * 'b, o) vec =
  fun p l1 l2 -> match p, l1, l2 with
  | MinZero1, Nil, _ -> Nil
  | MinZero2, _, Nil -> Nil
  | MinSucc p', Cons (x, xs), Cons (y, ys) ->
      Cons ((x, y), zip_matching p' xs ys)

(* 
`MinZero1` (`min 0 n = 0`) and `MinZero2` (`min m 0 = 0`) stop at an empty 
vector; `MinSucc` consumes one element from each and recurses. The proof picks 
exactly the case that the two vectors' shapes allow, so the match is exhaustive.
*)
