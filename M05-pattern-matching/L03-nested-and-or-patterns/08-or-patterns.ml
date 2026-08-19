(* 
Often, you want several patterns to share the same right-hand side. A classic
example: testing whether a character is a vowel.
*)
let is_vowel = function
	| 'a' | 'e' | 'i' | 'o' | 'u' -> true
	| _ -> false
(*=> val is_vowel : char -> bool = <fun> *)

let _ = is_vowel 'a'
(*=> - : bool = true *)

let _ = is_vowel 'b'
(*=> - : bool = false *)

(* 
The `|` between 'a', 'e', 'i', 'o', 'u' is the _or-pattern combinator_. It is
not the same as the leading `|` at the start of each clause. The leading `|`
separates clauses; the internal `|` combines sub-patterns. 

Without or-patterns, the same logic needs five clauses:

	let is_vowel = function
	| 'a' -> true
	| 'e' -> true
	| 'i' -> true
	| 'o' -> true
	| 'u' -> true
	| _ -> false
*)

(* 
Or-patterns work on variants too:
*)
type direction = North | South | East | West

let is_horizontal = function
	| East | West -> true
	| North | South -> false
(*=> val is_horizontal : direction -> bool = <fun> *)

let _ = is_horizontal East
(*=> - : bool = true *)

let _ = is_horizontal North
(*=> - : bool = false *)
