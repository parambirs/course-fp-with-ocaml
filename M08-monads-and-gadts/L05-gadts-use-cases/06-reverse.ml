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
`reverse`: the obvious version doesn't work
*)
let rec rev l acc =
  match l with 
  | Nil -> acc
  | Cons (x, xs) -> rev xs (Cons (x, acc))
(* 
Its result length is `'m + 'n` (the two pieces added), so its type would be
`('a, 'm) vec -> ('a, 'n) vec -> ('a, 'm + 'n) vec`.

But OCaml's types cannot _add_: there is no `'m + 'n`, so this version cannot
be given a length-indexed type.
*)  

(* 
`reverse`: with successor only
*)
let rec snoc : type n. ('a, n) vec -> 'a -> ('a, n s) vec =
  fun l x ->
    match l with
    | Nil -> Cons (x, Nil)
    | Cons (y, ys) -> Cons (y, snoc ys x)

let rec rev : type n. ('a, n) vec -> ('a, n) vec =
  fun l ->
    match l with 
    | Nil -> Nil
    | Cons (x, xs) -> snoc (rev xs) x


let _ = rev v
(*=> - : (int, z s s s) vec = Cons (3, Cons (2, Cons (1, Nil))) *)

(* 
- `snoc` adds one element (`n` to `n s`); `rev`'s type keeps the _same_ length `n`
- but it is O(n^2); `snoc` is O(n), called n times
- The O(n) accumulator version needs _type-level addition_; the aside on type-
  level arithmetic develops it.
*)

(* 
These vectors put the _length_ in the type; heterogeneous lists put the _element
types_ there instead. Both are the same move: encode a structural invariant as
a type index, and the compiler checks it for you.
*)
