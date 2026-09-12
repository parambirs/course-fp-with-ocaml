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
`map`: length-preserving
*)
let rec map : type n. 
    ('a -> 'b) -> ('a, n) vec -> ('b, n) vec =
  fun f l ->
    match l with
    | Nil -> Nil
    | Cons (x, xs) -> Cons (f x, map f xs)
(*=> val map : ('a -> 'b) -> ('a, 'n) vec -> ('b, 'n) vec = <fun> *)
(* 
The result type carries the _same_ length index `n` as the input. Length
preservation is enforced by the type, not just intended.
*)

let _ = map (fun x -> x * 10) v
(*=> - : (int, z s s s) vec = Cons (10, Cons (20, Cons (30, Nil))) *)
