type 'a lstream = LCons of 'a * 'a lstream Lazy.t

let lhd (LCons (x, _)) = x
let ltl (LCons (_, t)) = Lazy.force t

let rec ltake n s =
  if n = 0 then [] else (lhd s) :: ltake (n - 1) (ltl s)

let rec lzip f s1 s2 =
  LCons (f (lhd s1) (lhd s2), lazy (lzip f (ltl s1) (ltl s2)))

(* 
Swap the thunk-based stream for the _lazy_ stream:
*)

let rec lfibs = 
  LCons
    ( 1,
      lazy (LCons (1, lazy (lzip (+) lfibs (ltl lfibs))))
    )
(*=> val lfibs : int lstream = LCons (1, <lazy>) *)

let _ = ltake 10 lfibs
(*=> - : int list = [1; 1; 2; 3; 5; 8; 13; 21; 34; 55] *)

(* 
Now each `lfibs` node is forced _once_ and memoized. The `lzip` on the right
re-reads already-computed nodes instead of rebuilding them, so `ltake 50 lfibs`
is *linear*. 

This is the payoff of memoization: same code shape, exponential to linear, just
by replacing the thunk with a `lazy`.
*)

let _ = ltake 50 lfibs
(*=> 
- : int list =
[1; 1; 2; 3; 5; 8; 13; 21; 34; 55; 89; 144; 233; 377; 610; 987; 1597; 2584;
 4181; 6765; 10946; 17711; 28657; 46368; 75025; 121393; 196418; 317811;
 514229; 832040; 1346269; 2178309; 3524578; 5702887; 9227465; 14930352;
 24157817; 39088169; 63245986; 102334155; 165580141; 267914296; 433494437;
 701408733; 1134903170; 1836311903; 2971215073; 4807526976; 7778742049;
 12586269025] *)
