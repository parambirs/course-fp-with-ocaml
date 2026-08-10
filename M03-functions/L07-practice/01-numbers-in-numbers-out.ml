(* 
Problem 1: `repeat_string`
--------------------------
Write a function

	repeat_string : string -> int -> string

so that `repeat_string s n` is `s` concatenated with itself `n` times. If `n <= 0`, 
return the empty string. For example,

	repeat_string "ab" 3 = "ababab"
*)
let rec repeat_string s n =
	if n <= 0 then ""
	else s ^ repeat_string s (n - 1)

let _ = repeat_string "ab" 3
(*=> - : string = "ababab" *)

(* 
Problem 2: `multiply`
---------------------
Write a function

	multiply : int -> int -> int

that returns the product `a * b` without using `*`: build it up by repeated 
addition and recursion. It should work when `b` is negative too. For example, 
`multiply 6 7 = 42` and `multiply 4 (-3) = -12`.
*)
let multiply a b =
	let rec mul y =
		if y = 0 then 0
		else if y = 1 then a
		else a + mul (y - 1)
	in
	let res = mul (abs b) in
	if b > 0 then res else (- res)

(* 
tail recursive version:
*)
let multiply a b =
	let rec mul acc y =
		if y = 0 then acc
		else mul (acc + a) (y - 1)
	in
	let res = mul 0 (abs b) in
	if b >= 0 then res else (- res)

let _ = multiply 6 7
(*=> - : int = 42 *)

let _ = multiply 4 (-3)
(*=> - : int = -12 *)

(* 
Problem 3: `reverse_int`
------------------------
Write a function

	reverse_int : int -> int

that reverses the decimal digits of a non-negative integer. For example, 
`reverse_int 1230 = 321` (a leading zero in the reversed number simply disappears). 
`reverse_int 0 = 0`.
*)
let reverse_int n =
	let rec go acc num =
		if num = 0 then acc
		else go (acc * 10 + (num mod 10)) (num / 10)
	in
	go 0 n

let _ = reverse_int 1230
(*=> - : int = 321 *)

let _ = reverse_int 0
(*=> - : int = 0 *)

(* 
Problem 4: `is_palindrome_int`
------------------------------
Write a function

	is_palindrome_int : int -> bool

that returns `true` when a non-negative integer reads the same forwards and 
backwards, and `false` otherwise. For example, `is_palindrome_int 12321 = true`
and `is_palindrome_int 1230 = false`.
*)
let is_palindrome_int n = 
	n = reverse_int n

let _ = is_palindrome_int 12321
(*=> - : bool = true *)

let _ = is_palindrome_int 1230
(*=> - : bool = false *)

(* 
Problem 5: `digital_root`
-------------------------
The _digital root_ of a non-negative integer is what you get by summing its 
digits, then summing the digits of that, and so on, until a single digit remains. 
Write

	digital_root : int -> int

so that, for example, `digital_root 12345 = 6` (because `1+2+3+4+5 = 15`, then 
`1+5 = 6`).
*)
let digital_root n =
	let rec sum_of_digits m =
		if m < 10 then m
		else (m mod 10) + sum_of_digits (m / 10)
	in
	let sum = sum_of_digits n in
	if sum < 10 then sum else sum_of_digits sum

let _ = digital_root 12345
(*=> - : int = 6 *)
