type z = Z            (* zero *)
type 'n s = S of 'n   (* successor, n+1 *)

let zero = Z        (* : z *)
let one = S Z       (* : z s *)
let two = S (S Z)   (* : z s s *)
let succ n = S n    (* 'n -> 'n s : add one *)
let pred (S n) = n  (* 'n s -> 'n : take one off *)

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

let v = Cons (1, Cons (2, Cons (3, Nil)))

(* 
`zip`: equal lengths only
*)
let rec zip : type n.
    ('a, n) vec -> ('b, n) vec -> ('a * 'b, n) vec =
  fun xs ys ->
    match (xs, ys) with
    | Nil, Nil -> Nil
    | Cons (x, xs), Cons (y, ys) -> Cons ((x, y), zip xs ys)
(*=> val zip : ('a, 'n) vec -> ('b, 'n) vec -> ('a * 'b, 'n) vec = <fun> *)

let _ = zip v (Cons ("a", Cons ("b", Nil)))
(*=> 
Error: The constructor Nil has type (string, z) vec
       but an expression was expected of type (string, z s) vec
       Type z is not compatible with type z s *)
(* 
error: v has length z s s s, this one z s s

Both inputs share the same length `n`, so zipping lists of different lengths
does not type-check. 

A `Nil` paired with a `Cons` would mean unequal lengths, which cannot happen
here, so the two cases are all OCaml needs.
*)
