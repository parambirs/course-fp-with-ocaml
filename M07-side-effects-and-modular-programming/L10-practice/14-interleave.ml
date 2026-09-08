(* 
Part 3: streams
*)

(* 
Problem 14: `interleave`
------------------------

Write a function

    interleave : 'a stream -> 'a stream -> 'a stream

that alternates between two streams: the first element of `s1`, then the first 
of `s2`, then the second of `s1`, and so on. For example, `
interleaving 0, 1, 2, ... with 100, 101, 102, ... gives 0, 100, 1, 101, 2, 102, ....`
*)

type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, t)) = t ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec from n = Cons (n, fun () -> from (n + 1))

let rec interleave s1 s2 = 
  Cons (hd s1, fun () -> Cons (hd s2, fun () -> interleave (tl s1) (tl s2)))

(* reference solution *)
let rec interleave s1 s2 =
  Cons (hd s1, fun () -> interleave s2 (tl s1))
