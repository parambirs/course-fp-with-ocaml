(* 
Local helpers: definitions inside `let ... in`
*)
let factorial n =
	let rec go acc n =
		if n = 0 then acc else go (acc * n) (n - 1)
	in
	go 1 n
(*=> val factorial : int -> int = <fun> *)

(* 
`go` is defined only inside the body of the outer function. The name `go` is
_not_ visible outside `factorial`; you cannot call `go 1 5` from somewhere else
in the file.
*)

(* 
The local helper pattern is core to readable OCaml. Any time you have a function
that needs an accumulator, or a different argument order from what the caller
expects, define the helper locally and shape the outer function to be the API
you want callers to see. 

The caller sees `factorial: int -> int`; they never have to know about `go` or
about the starting accumulator `1`.

This is the same argument as for `private` methods in object-oriented languages,
or `static` functions in C: by default, hide implementation details. Expose only
the API. In OCaml the hiding-mechanism for functions inside another function is
`let ... in`; the hiding-mechanism for functions inside a module is the `.mli 
file`.
*)

(* 
When to make a helper top-level? Sometimes, the "helper" is genuinely useful on
its own. The classic pair is `gcd` and `lcm`. You do not want `gcd` hidden inside
`lcm`; you want it top-level so anyone can reuse it.

The rule of thumb:
- Top-level if the helper has a meaningful, reusable name that other callers
 	might want. `gcd`, `factorial`, `power`. The function stands on its own.
- Local if the helper is a tactical aid for one outer function: an accumulator-
	passing version, an unfolded base case, a renamed-and-reordered variant. `go`,
	`aux`, `loop`. Nobody outside the outer function would want to call it.
*)
let rec gcd m n = if n = 0 then m else gcd n (m mod n)
(*=> val gcd : int -> int -> int = <fun> *)

let lcm m n = m * n / gcd m n
(*=> val lcm : int -> int -> int = <fun> *)

(* 
Code check: hide the helper
---------------------------
Write `bit_count : int -> int` that returns the number of `1`s in the binary 
representation of a non-negative integer. Use a local tail-recursive helper 
inside `bit_count`; the helper must not be visible at the top level.
*)
let bit_count n =
	let rec go acc n =
		let right_shifted = (n asr 1) in
		if n = 0 then acc
		else if n mod 2 == 1 then go (acc + 1) right_shifted
		else go acc right_shifted
	in 
	go 0 n

