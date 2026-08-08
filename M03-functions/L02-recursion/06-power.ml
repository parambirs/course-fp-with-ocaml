(* 
The rhythm for reading or writing a recursive function:
1. What is the input made of? Number (zero or successor)? List (empty or cons)?
2. What is the base case? Answer for the smallest input.
3. What is the recursive case? Trust the function on smaller input; combine with
	current piece.

This is the **inductive style**.
*)

(* 
Compute `x^n` for non-negative integer `n`.
*)
let rec power x n = if n = 0 then 1 else x * power x (n - 1)
(*=> val power : int -> int -> int = <fun> *)

let _ = power 2 10
(*=> - : int = 1024 *)
