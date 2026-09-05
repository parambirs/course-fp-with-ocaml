type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, xs)) = xs ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec drop n s =
  if n = 0 then s else drop (n - 1) (tl s)  

let rec map f s =
  Cons(f (hd s), fun () -> map f (tl s))

let rec filter p s =
  if p (hd s) then Cons (hd s, fun () -> filter p (tl s))
  else filter p (tl s)

let rec zip f s1 s2 =
  Cons (f (hd s1) (hd s2), fun () -> zip f (tl s1) (tl s2))

(* 
A famous use of streams: produce the infinite stream of primes using the sieve
of Eratosthenes. The idea:
- Start with the stream `[2; 3; 4; 5; 6; 7; ...]`
- The head is `2`: a prime
- Filter out every multiple of `2` from the tail
- The new head is `3`: a prime
- Filter out every multiple of `3` from the tail
- Repeat

Each step contributes one prime and produces a smaller (still infinite) stream
of candidates.
*)
let rec from n = Cons (n, fun () -> from (n + 1))

let rec sieve s =
  let p = hd s in
  Cons
    ( p,
      fun () -> 
        sieve (filter (fun x -> x mod p <> 0) (tl s)))
(*=> val sieve : int stream -> int stream = <fun> *)

let primes = sieve (from 2)
(*=> val primes : int stream = Cons (2, <fun>) *)

let _ = take 20 primes
(*=> [2; 3; 5; 7; 11; 13; 17; 19; 23; 29; 31; 37; 41; 43; 47; 53; 59; 61; 67; 71] *)
