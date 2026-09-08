(* 
Problem 17: `iterate`
---------------------

Write the _unfold_ combinator

    iterate : ('a -> 'a) -> 'a -> 'a stream

so that `iterate f x` is the stream `x, f x, f (f x), f (f (f x)), ...`. For 
example, `iterate (fun n -> n * 2) 1` is the powers of two `1, 2, 4, 8, 16, ...,` 
and `iterate (fun n -> n + 1) 0` is the naturals.
*)

type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec iterate f x = 
  Cons(x, fun () -> iterate f (f x))
  