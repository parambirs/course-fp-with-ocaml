(* 
Problem 11: `beats`

Define a type for the three moves of rock-paper-scissors and a function

	beats : move -> move -> bool

that returns `true` when the first move beats the second. Rock beats scissors, 
scissors beats paper, and paper beats rock; anything else (including a tie) is 
`false`.
*)
type move = Rock | Paper | Scissors

let beats a b =
	match a, b with
	| Rock, Scissors | Scissors, Paper | Paper, Rock -> true
	| _ -> false
(*=> val beats : move -> move -> bool = <fun> *)


(* 
Problem 12: `nat` (natural numbers)

Here is a type that builds the natural numbers from scratch: `Zero`, and `Succ n`
(the successor, "one more than n"). So `2` is `Succ (Succ Zero)`. Implement two 
functions:

	to_int : nat -> int
	add    : nat -> nat -> nat

`to_int` converts a `nat` to an ordinary `int`, and `add` adds two naturals 
(returning a nat).
*)
type nat = Zero | Succ of nat

let rec to_int = function
	| Zero -> 0
	| Succ x -> 1 + (to_int x)
(*=> val to_int : nat -> int = <fun> *)

let rec add a b = 
	match a, b with
	| n, Zero -> n
	| n, Succ x -> add (Succ n) x
(* val add : nat -> nat -> nat = <fun> *)

(* Reference solution: *)
let rec add a b =
  match a with
  | Zero -> b
  | Succ m -> Succ (add m b)
