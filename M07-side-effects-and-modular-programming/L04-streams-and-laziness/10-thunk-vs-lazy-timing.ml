(* thunk-based stream *)
type 'a stream = Cons of 'a * (unit -> 'a stream)

let hd (Cons (x, _)) = x
let tl (Cons (_, xs)) = xs ()

let rec take n s =
  if n = 0 then [] else hd s :: take (n - 1) (tl s)

let rec zip f s1 s2 =
  Cons (f (hd s1) (hd s2), fun () -> zip f (tl s1) (tl s2))

let rec fibs = 
  Cons
    ( 1,
      fun () -> Cons (1, fun () -> zip (+) fibs (tl fibs))
    )

(* lazy-based stream *)
type 'a lstream = LCons of 'a * 'a lstream Lazy.t

let lhd (LCons (x, _)) = x
let ltl (LCons (_, t)) = Lazy.force t

let rec ltake n s =
  if n = 0 then [] else (lhd s) :: ltake (n - 1) (ltl s)

let rec lzip f s1 s2 =
  LCons (f (lhd s1) (lhd s2), lazy (lzip f (ltl s1) (ltl s2)))

let rec lfibs = 
  LCons
    ( 1,
      lazy (LCons (1, lazy (lzip (+) lfibs (ltl lfibs))))
    )

(* 
`Sys.time` reports the _processor_ time (in seconds) the program has used, not 
the wall clock; for a single-threaded pure computation like this the two track 
each other closely.
*)
let time_it f =
  let t0 = Sys.time () in
  let r = f () in
  (r, (Sys.time () -. t0) *. 1000.0)
(*=> val time_it : (unit -> 'a) -> 'a * float = <fun> *)

(* thunk stream: recomputes the prefix exponentially *)
let _ = time_it (fun () -> take 31 fibs)
(*=> - : int list * float =
([1; 1; 2; 3; 5; 8; 13; 21; 34; 55; 89; 144; 233; 377; 610; 987; 1597; 2584;
  4181; 6765; 10946; 17711; 28657; 46368; 75025; 121393; 196418; 317811;
  514229; 832040; 1346269],
 2271.91999999996597) *)

(* lazy stream: each node memoized, linear *)
let _ = time_it (fun () -> ltake 31 lfibs)
(*=> - : int list * float =
([1; 1; 2; 3; 5; 8; 13; 21; 34; 55; 89; 144; 233; 377; 610; 987; 1597; 2584;
  4181; 6765; 10946; 17711; 28657; 46368; 75025; 121393; 196418; 317811;
  514229; 832040; 1346269],
 0.0140000000214968168) *)

 (* 
 The thunk version takes hundreds of milliseconds (and roughly doubles for each
 extra element); the lazy version is effectively instant.
 *)
