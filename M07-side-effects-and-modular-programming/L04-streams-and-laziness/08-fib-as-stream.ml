type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, xs)) = xs ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec zip f s1 s2 =
  Cons (f (hd s1) (hd s2), fun () -> zip f (tl s1) (tl s2))

(* 
A neat trick: the Fibonacci sequence `1, 1, 2, 3, 5, 8, 13, 21, ...` satisfies
`f(n) = f(n-1) + f(n-2)`.

If `fibs` is the sequence, then `tl fibs` is the same sequence shifted by one.

Zipping `fibs` with `tl fibs` element-wise under `+` gives the sequence shifted
by _two_. Prepending `1; 1` to that shifted sum recovers `fibs`.
*)

let rec fibs = 
  Cons
    ( 1,
      fun () -> Cons (1, fun () -> zip (+) fibs (tl fibs))
    )
(*=> val fibs : int stream = Cons (1, <fun>) *)

let _ = take 10 fibs
(*=> - : int list = [1; 1; 2; 3; 5; 8; 13; 21; 34; 55] *)

(* 
`fibs = 1, 1, (fibs + tl fibs)`: the recurrence as a stream.

The thunk wrapping is what makes this safe: the inner references to `fibs` and
`tl fibs` are inside delayed expressions, so they are not forced when `fibs`
is being constructed.
*)

(* 
It produces the right answer, but it is _exponentially slow_. Each `tl fibs`
rebuilds the shifted stream from scratch.
*)

let _ = take 50 fibs (* hangs!!! *)
