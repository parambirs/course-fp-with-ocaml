(* 
The general rule of thumb: write the naive recursive form first. It is almost
always the clearest expression of the algorithm and it is what you should reach
for in a sketch or a small script. If the function will be called on large 
inputs (long lists, large numbers, in hot paths), convert to tail-recursive form
using the accumulator pattern.
*)

(* 
The Fibonacci numbers are defined by `F(0) = 0`, `F(1) = 1`, and 
`F(n) = F(n-1) + F(n-2)` for `n >= 2`.
*)
let rec fib n =
	if n < 2 then n else fib (n - 1) + fib (n - 2)
(*=> val fib : int -> int = <fun> *)

let _ = fib 20
(*=> - : int = 6765 *)

let _ = fib 50
(*=> hangs..... no result  *)

(* 
The trouble is performance. Each call to `fib n` for (`n >= 2`) makes _two_
recursive calls. So the work to compute `fib n` is proportional to the number
of nodes in a binary call tree of depth `n`, which is exponential. 

Specifically, the number of function calls to compute `fib n` is roughly `phi^n` 
where `phi = 1.618...` is the golden ratio. So, `fib 30` does about a million
calls, `fib 40` does about 150 million calls, `fib 50` does about 20 billion
calls.

Why is naive Fibonacci so slow?

The cause is _overlapping subproblems_. When `fib 5` computes `fib 4 + fib 3`,
the call to `fib 4` itself computes `fib 3 + fib 2`. So `fib 3` is computed
_twice_ (once directly, once inside `fib 4`). `fib 2` is computed 3 times, 
`fib 1` five times, `fib 0` three times. The deeper the recursion, the more
redundant work.

The fix is to compute each value only once and feed it forward. The cleanest way
in a pure-functional style is to carry the last _two_ values as an accumulator
pair and update them as you go:
*)
let fib n =
	let rec go a b k =
		if k = n then a else go b (a + b) (k + 1)
	in
	go 0 1 0
(*=> val fib : int -> int = <fun> *)

let _ = fib 50
(*=> - : int = 12586269025 *)

(* 
The two-accumulator trick works for any recurrence that depends on the last _k_
values: keep a window of those values as the accumulator. Many common sequences
(Lucas numbers, Padovan numbers, etc.) yield to the same shape. The general
technique of caching intermediate results is called _memoisation_.
*)

(* 
This `fib` is also tail-recursive, so it runs in constant stack space.
*)
