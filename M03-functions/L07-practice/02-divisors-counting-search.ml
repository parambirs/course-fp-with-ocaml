(* 
Problem 6: `count_divisors`
---------------------------
Write a function

	count_divisors : int -> int

that returns how many positive integers divide `n` exactly (for `n >= 1`). For 
example, `count_divisors 12 = 6` (the divisors are 1, 2, 3, 4, 6, 12) and 
`count_divisors 13 = 2` (1 and 13).
*)
let count_divisors n =
	let rec go acc m =
		if m = 0 then acc
		else 
			let cur = if n mod m = 0 then 1 else 0 in
			go (acc + cur) (m - 1)
	in
	go 0 n

let _ = count_divisors 12
(*=> - : int = 6 *)

let _ = count_divisors 13
(*=> - : int = 2 *)

(* 
Problem 7: `is_perfect`
-----------------------
A perfect number equals the sum of its proper divisors (its divisors excluding 
itself). Write

	is_perfect : int -> bool

that returns `true` exactly when `n` is perfect. For example, `is_perfect 6 = 
true` (because `1 + 2 + 3 = 6`) and `is_perfect 28 = true`, while `is_perfect 12 
= false`.
*)
let is_perfect n =
	let rec sum_divisors acc m =
		if m = 0 then acc
		else sum_divisors (acc + if n mod m = 0 then m else 0) (m - 1)
	in
	let sum = sum_divisors 0 (n - 1) in
	n > 0 && sum = n
(*=> val is_perfect : int -> bool = <fun> *)

let _ = is_perfect 6
(*=> - : bool = true *)

let _ = is_perfect 28
(*=> - : bool = true *)

let _ = is_perfect 12
(*=> - : bool = false *)

(* 
Problem 8: `choose`
-------------------
The binomial coefficient "n choose k" counts the ways to pick `k` items from `n`. 
It satisfies Pascal's rule: `choose n k = choose (n-1) (k-1) + choose (n-1) k`, 
with `choose n 0 = 1` and `choose n n = 1`. Write

	choose : int -> int -> int

returning `0` when `k < 0` or `k > n`. For example, choose `5 2 = 10`.
*)
let rec choose n k = 
	if k < 0 || k > n then 0
	else if k = 0 || k = n then 1
	else choose (n - 1) (k - 1) + choose (n - 1) k
(* val choose : int -> int -> int = <fun> *)

let _ = choose 5 2
(*=> - : int = 10 *)

(* 
Problem 9: `int_sqrt`
---------------------
Write a function

	int_sqrt : int -> int

that returns the _integer square root_ of `n >= 0`: the largest `i` with 
`i * i <= n`. For example, `int_sqrt 10 = 3` (since `3*3 = 9` but `4*4 = 16`) 
and `int_sqrt 16 = 4`. Do not use any floating-point or library square-root 
function; search with recursion.
*)
let int_sqrt n =
	let rec find i =
		if i * i > n then i - 1
		else find (i + 1)
	in
	find 0
(* val int_sqrt : int -> int = <fun> *)

let _ = int_sqrt 10
(*=> - : int = 3 *)

let _ = int_sqrt 16
(*=> - : int = 4 *)
