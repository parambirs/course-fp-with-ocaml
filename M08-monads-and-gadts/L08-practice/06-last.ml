(* 
Problem 6: `last`

The stdlib has no `List.last`; a hand-rolled one returns an `'a option` (or 
raises) because the list might be empty. On vectors the _type_ can demand 
non-emptiness: an index of `n s` means length at least one, so `last` returns a 
bare `'a`.
*)
type z = Z
type 'n s = S of 'n

type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

(* 
Implement `last : ('a, n s) vec -> 'a`, the last element of a non-empty vector. 
(Hint: a non-empty vector is either a singleton `Cons (x, Nil)` or has a 
non-empty tail; the recursive call needs the tail's _pattern_ to say so.)
*)
let rec last : type n. ('a, n s) vec -> 'a =
 fun l -> 
  match l with
  | Cons(x, Nil) -> x
  | Cons(_, (Cons(_,_) as rest)) -> last rest

(* reference solution *)
let rec last : type n. ('a, n s) vec -> 'a = function
  | Cons (x, Nil) -> x
  | Cons (_, (Cons _ as tl)) -> last tl

(* 
No `Nil` case is needed: the input index is `n s`, and `Nil : ('a, z) vec` can 
never have a successor index, so the compiler refutes it by itself; the two 
cases are exhaustive. The second pattern must be `Cons (_, (Cons _ as tl))`, not 
a bare `Cons (_, tl)`: a bare `tl` only has the abstract length `n`, and `last` 
demands a successor index. Matching the tail against `Cons _` refines its length 
to a successor, which is exactly the proof the recursive call needs. And last 
`Nil` does not compile at all, so the empty-list crash of a list-based `last` 
cannot be written.
*)
