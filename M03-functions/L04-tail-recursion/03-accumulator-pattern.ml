(* 
The most common way to make a non-tail-recursive function tail-recursive is the
_accumulator pattern_. The idea: move the work that was happening _after_ the
recursive call to happen _before_ it. To do that, you add an extra parameter
(the accumulator) that carries the partial result down through the recursion.
When you hit the base case, the accumulator holds the answer; just return it.

For `sum_up_to`, we will add `n` _to a running total_ on the way down, and the
base case will return that running total directly.
*)
let sum_up_to n =
	let rec go acc n =
		if n = 0 then acc else go (acc + n) (n - 1)
	in
	go 0 n
(*=> val sum_up_to : int -> int = <fun> *)

let _ = sum_up_to 1_000_000_000
(*=> - : int = 500000000500000000 *)

(* 
The structure has three parts worth naming:
1. An outer function, `sum_up_to n`, with the original API. The caller does not
	know or care about the accumulator.
2. An inner helper `go`, with an extra parameter `acc` that does the real recursion
3. An initial call to `go 0 n` that supplies the starting accumulator. In general,
	the initial accumulator is whatever the base case of the original function
	returned.
*)

(* 
The C version and the tail-recursive OCaml version compile to nearly identical
assembly: same register usage, same loop structure, same number of instructions.
Think of tail recursion as "the functional way to write a `for` loop".
*)

let factorial n =
	let rec go acc n =
		if n = 0 then acc else go (acc * n) (n - 1)
	in 
	go 1 n
(*=> val factorial : int -> int = <fun> *)

let _ = factorial 10
(*=> - : int = 3628800 *)

(* 
One caveat worth noting: `factorial 100` does not overflow the stack (thanks to
TCO), but it does overflow OCaml's `int`. The mathematical result of `100!` is
a 158-digit number, far beyond the range of any 63-bit integer. Multiplications
silently wrap around, and you get a garbage value.

For arbitrary-precision arithmetic, the Zarith library gives you `Z.t`, which
can hold integers of any size. 
*)

(* 
Not every recursive function admits this rewrite cleanly.
*)

(* 
Three questions to ask when you turn an `O(n)`-stack function into a tail-recursive
one:

1. What is the running result?
This is the value the function computes incrementally as it walks the input. Make
it a new parameter, conventionally `acc`.

2. What is its starting value?
Whatever the original function would have returned in the base case. 

3. What happens to it at each step?
Whatever the original function did _after_ the recursive call. Apply it to `acc`
_before_ recursing, so the recursive call sits in tail position.

*)