(* 
The naive `power` function takes `n` recursive calls to compute `x^n`:
*)
let rec power x n = if n = 0 then 1 else x * power x (n - 1)
(*=> val power : int -> int -> int = <fun> *)

(* 
We can do much better by _halving_ the exponent at each step instead of 
decrementing.
- `n` even: `x^n = (x^(n/2))^2`. One recursive call
- `n` odd: `x^n = x * x^(n-1)`. One recursive call, but new exponent `n-1` is even
*)
let rec fast_power x n =
	if n = 0 then 1
	else if n mod 2 = 0 then
		let half = fast_power x (n / 2) in
		half * half
	else x * fast_power x (n - 1)
(*=> val fast_power : int -> int -> int = <fun> *)

let _ = fast_power 2 30
(*=> - : int = 1073741824 *)

(* 
The recursion depth is _logarithmic_ in `n`, not linear. For `n = 1_000_000`, the
naive `power` makes a million recursive calls; `fast_power` makes about forty.
The trick ("decompose by parity") is the same one that underlies fast matrix
exponentiation, modular exponentiation in cryptography, and many related
algorithms.

`fast_power` is _not_ tail-recursive. The accumulator pattern does not unfold
cleanly here: the running result depends on values you do not know yet. For
typical exponents (`n` up to a few thousand), the logarithmic depth is
comfortably small (under 20 frames for `n` up to a million), so non-tail
recursion is fine.
*)

(* 
When naive recursion is fine

If the input is bounded (you know `n` is at most a few thousand, or the list has
at most a few hundred elements), the naive recursive form runs in plenty of
stack and reads cleaner. The extra clarity of
	`let rec sum xs = match xs with | [] -> 0 | x :: rest -> x + sum rest`
over the accumulator form is real, and worth the constant-factor stack use when
stack use is not a problem.

Tail recursion matters when:
- The input might be very large: lists with millions of elements, numeric
	arguments in the millions, recursion that walks deep trees
- The function is called frequently and you want it cheap on any input
- You are writing library code others will call with unknown-sized inputs

For one-off computations on small data, write the natural recursive form and
move on. You can rewrite to tail-recursive later if a profiler or stack overflow
tells you to.
*)
