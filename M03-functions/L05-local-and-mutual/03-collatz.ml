(* 
The Collatz sequence is a classic small example: take a positive integer; halve
it if even, triple-and-add-one if odd; stop at 1. The conjecture is that the
sequence reaches 1 for every positive starting value.
*)
let collatz n =
	let rec step n =
		print_endline (string_of_int n);
		if n = 1 then ()
		else if n mod 2 = 0 then step (n / 2)
		else step ((3 * n) + 1)
	in
	step n
