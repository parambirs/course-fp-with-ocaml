(* 
Here is a function that prints `n`, `n-1`, ..., 0, in order:
*)
let rec count_down n =
	if n < 0 then ()
	else begin
		print_endline (string_of_int n);
		count_down (n - 1)
	end
(*=> val count_down : int -> unit = <fun> *)

let _ = count_down 5
(*=>  
5
4
3
2
1
0
- : unit = ()
*)

(* 
- Base case `n < 0`: do nothing
- Recursive case: print `n`, then recur on `n-1`
*)

(* 
The `begin ... end` brackets are just syntactic sugar for `(...)`: they group
multiple statements into one expression. `begin/end` is the more readable
form in OCaml; plain parens work too.
*)

(* 
Here is a recursive sum function:
*)
let rec sum_up_to n =
	if n = 0 then 0 else n + sum_up_to (n - 1)
(*=> val sum_up_to : int -> int = <fun> *)

let _ = sum_up_to 10
(*=> - : int = 55 *)

(* 
There is a closed-form expression for this sum, `n * (n + 1) / 2`, which is 
constant-time rather than linear-time; in real code you would use the closed
form. The recursive version exists to illustrate the pattern.
*)