(* 
Problem 10: `trailing_zeros`
----------------------------
Write a function

	trailing_zeros : int -> int

that returns how many times `2` divides `n` evenly, for `n >= 1`: equivalently, 
the number of trailing zeros in `n`'s binary form. For example, 
`trailing_zeros 40 = 3` (since `40 = 8 * 5` and `8 = 2^3`), and 
`trailing_zeros 7 = 0`.

Implement `trailing_zeros`. Halve `n` while it stays even, counting the halvings 
in an accumulator.
*)
let trailing_zeros n =
	let rec go acc m =
		if m mod 2 = 1 then acc
		else go (acc + 1) (m / 2)
	in
	go 0 n

let _ = trailing_zeros 40
(*=> - : int = 3 *)

let _ = trailing_zeros 7
(*=> - : int = 0 *)

(* 
Problem 11: `female` and `male` (Hofstadter sequences)
------------------------------------------------------
Hofstadter's _Female_ and _Male_ sequences are defined together, each in terms 
of the other:

female 0 = 1                       male 0 = 0
female n = n - male (female (n-1))  male n = n - female (male (n-1))

Write both as a single mutually recursive declaration (`let rec female n = ... 
and male n = ...`), each of type `int -> int`. For example, `female 5 = 3` and 
`male 5 = 3`.
*)
let rec female n =
	if n = 0 then 1
	else n - male (female (n - 1))
and male n = 
	if n = 0 then 0
	else n - female (male (n - 1))
(*=>
val female : int -> int = <fun>
val male : int -> int = <fun>
*)

let _ = female 5
(*=> - : int = 3 *)

let _ = male 5
(*=> - : int = 3 *)

(* 
Problem 12: `fixpoint`
----------------------
Write a higher-order function

	fixpoint : (int -> int) -> int -> int

that applies `f` to `x`, then to the result, and so on, stopping as soon as 
applying `f` no longer changes the value, and returning that value. For example, 
`fixpoint (fun n -> n / 2) 100 = 0` (halving repeatedly bottoms out at `0`, and 
`0 / 2 = 0`).
*)
let rec fixpoint f x =
	let y = f x in
	if y = x then x else fixpoint f y

let _ = fixpoint (fun n -> n / 2) 100
(*=> - : int = 0 *)
