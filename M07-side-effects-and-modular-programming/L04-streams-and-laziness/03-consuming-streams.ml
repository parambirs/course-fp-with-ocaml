type 'a stream = Cons of 'a * (unit -> 'a stream)

let rec zero_ones =
  Cons (0, fun () -> Cons (1, fun () -> zero_ones))

let hd (Cons (x, _)) = x
let tl (Cons (_, xs)) = xs ()

(* 
A stream is infinite, but you almost always want a _finite prefix_ of it: the
first 10 primes, the first 30 fibonacci numbers.

The `take` function walks the stream, forcing one tail per element, building up
a list of length `n`. The first `n` nodes get computed; the rest stay as thunks.
*)
let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)
(*=> val take : int -> 'a stream -> 'a list = <fun> *)

let _ = take 10 zero_ones
(*=> - : int list = [0; 1; 0; 1; 0; 1; 0; 1; 0; 1] *)

(* 
A companion, `drop`, throws away the first `n` elements and returns the rest of
the stream;
*)
let rec drop n s =
  if n = 0 then s else drop (n - 1) (tl s)
(*=> val drop : int -> 'a stream -> 'a stream = <fun> *)

let _ = drop 1 zero_ones
(*=> - : int stream = Cons (1, <fun>) *)

let _ = hd (drop 3 zero_ones)
(*=> - : int = 1 *)
