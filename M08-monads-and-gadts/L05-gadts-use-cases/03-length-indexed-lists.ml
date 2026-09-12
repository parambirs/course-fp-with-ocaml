(* 
length-indexed lists

The standard `List.hd []` and `List.tl []` raise at runtime, the way indexing
past the end of a C array is undefined behaviour. We can turn those into _compile_
errors by recording the list's _length_ in its type.
*)

(* 
To do that we first need _numbers that live in types_. We build them the way 
you count on your fingers: `z` is zero, and `'n s` (`s` for _successor) is one
more than `'n`.

So `z` is 0, `z s` is 1, `z s s` is 2, and so on, the classic _Peano_ encoding:
*)
type z = Z            (* zero *)
type 'n s = S of 'n   (* successor, n+1 *)

let zero = Z        (* : z *)
let one = S Z       (* : z s *)
let two = S (S Z)   (* : z s s *)
let succ n = S n    (* 'n -> 'n s : add one *)
let pred (S n) = n  (* 'n s -> 'n : take one off *)

(* 
- `z`, `z s`, `z s s`, ... are the naturals, one `S` per unit
- `succ` adds an `S`; `pred` peels one off, and takes only `'n s`, so the
  predecessor of zero cannot even be written
*)
let _ = succ zero;;
(*=> - : z s = S Z *)

let _ = pred one;;
(*=> - : z = Z *)

(* 
A list type that carries one of these numbers as an index records how long the
list is, and the compiler keeps it honest:
*)
type ('a, _) vec =
  | Nil : ('a, z) vec
  | Cons : 'a * ('a, 'n) vec -> ('a, 'n s) vec

let v = Cons (1, Cons (2, Cons (3, Nil)))
(*=> val v : (int, z s s s) vec = Cons (1, Cons (2, Cons (3, Nil))) *)
(* 
The length is in the index: `Nil` has length `z`, and each `Cons` adds one `s`.
So `v`'s type says "three ints"
*)

(* 
Safe `hd` and `tl`. They take only `'n s`-length vectors: the non-empty ones
(length at least one). `hd Nil` will not compile, so the `List.hd []` crash can
no longer be written.
*)
let hd : type n. ('a, n s) vec -> 'a =
  fun (Cons (x, _)) -> x
(*=> val hd : ('a, 'n s) vec -> 'a = <fun> *)

let tl : type n. ('a, n s) vec -> ('a, n) vec =
  fun (Cons (_, xs)) -> xs
(*=> val tl : ('a, 'n s) vec -> ('a, 'n) vec = <fun> *)
(* 
OCaml knows `Nil` cannot have a length-`'n s' type, so the single `Cons` case is
already complete (no missing-case warning).
*)

let _ = hd v
(*=> - : int = 1 *)

let _ = hd Nil
(*=> 
Error: The constructor Nil has type ('a, z) vec
       but an expression was expected of type ('a, 'b s) vec
       Type z is not compatible with type 'b s *)

