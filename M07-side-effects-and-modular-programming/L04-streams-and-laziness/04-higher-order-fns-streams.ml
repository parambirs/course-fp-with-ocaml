type 'a stream = Cons of 'a * (unit -> 'a stream)

let rec zero_ones =
  Cons (0, fun () -> Cons (1, fun () -> zero_ones))

let hd (Cons (x, _)) = x
let tl (Cons (_, xs)) = xs ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec drop n s =
  if n = 0 then s else drop (n - 1) (tl s)  

(* 
Higher-order functions on streams:

`map` applies a function to every element
`filter` keeps only the elements satisfying a predicate
`zip` walks two streams in lockstep
*)
let rec map f s =
  Cons(f (hd s), fun () -> map f (tl s))
(*=> val map : ('a -> 'b) -> 'a stream -> 'b stream = <fun> *)

let rec filter p s =
  if p (hd s) then Cons (hd s, fun () -> filter p (tl s))
  else filter p (tl s)
(*=> val filter : ('a -> bool) -> 'a stream -> 'a stream = <fun> *)

let rec zip f s1 s2 =
  Cons (f (hd s1) (hd s2), fun () -> zip f (tl s1) (tl s2))
(*=> val zip : ('a -> 'b -> 'c) -> 'a stream -> 'b stream -> 'c stream = <fun> *)

(* 
Notice that each builds a `Cons` whose tail is a thunk that recurses. The
recursion is *not* eager; it happens one tail at a time, when the consumer asks
for more.
*)
let zero_ones_str = map string_of_int zero_ones
(*=> val zero_ones_str : string stream = Cons ("0", <fun>) *)

let _ = take 6 zero_ones_str
(*=> - : string list = ["0"; "1"; "0"; "1"; "0"; "1"] *)

(* 
The mapped stream is itself infinite; we extract a finite prefix with `take`.

A subtlety in `filter`: if no element of the stream satisfies the predicate,
`filter` will spin forever looking for one. Use `filter` only when you know 
matching elements occur regularly.
*)

let rec from n = Cons(n, fun () -> from (n + 1))
(*=> val from : int -> int stream = <fun> *)

let _ = take 5 (map (fun x -> x * x) (from 1))
(*=> - : int list = [1; 4; 9; 16; 25] *)

let _ = take 5 (filter (fun x -> x mod 3 = 0) (from 1))
(*=> - : int list = [3; 6; 9; 12; 15] *)

let _ = take 5 (zip (+) (from 1) (from 100))
(*=> - : int list = [101; 103; 105; 107; 109] *)
