(* 
A recursive function does not have to make exactly one recursive call per case.
Fibonacci makes two:
*)
let rec fib n =
	if n < 2 then n else fib (n - 1) + fib (n - 2)
(*=> val fib : int -> int = <fun> *)

let _ = fib 10
(* - : int = 55 *)

(* 
This implementation is _slow_ for large `n`. Each call computes `fib (n-1)` and
`fib (n-2)`; both of those compute overlapping subproblems from scratch. The
number of function calls grows exponentially. 

The classic fix is _memoisation_ (caching already-computed results) or _iterative
bottom-up computation_ (building up from `fib 0` and `fib 1`).
*)
