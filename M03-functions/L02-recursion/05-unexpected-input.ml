(* 
Consider `factorial`. What if you call it with a negative input? If `n = -1`,
the recursive call is `factorial (-2)`, then `factorial (-3)`, and so on: the
recursion moves _away_ from the base case.
*)
let rec factorial n =
	if n = 0 then 1
	else n * factorial (n - 1)
(*=> val factorial : int -> int = <fun> *)

let _ = factorial (-1)
(*=> Stack overflow during evaluation (looping recursion?). *)

(* 
Fix 1
-----
Loosen the base case to catch bad inputs.
This is permissive: it silently treats nonsense inputs as `0!`.
*)
let rec factorial n =
	if n <= 0 then 1 else n * factorial (n - 1)
(*=> val factorial : int -> int = <fun> *)

let _ = factorial (-1)
(*=> - : int = 1 *)

(* 
Fix 2
-----
Be strict about valid inputs: reject bad inputs. `invalid_arg` raises an
exception. This rejects nonsense inputs with a runtime error.
*)
let rec factorial n =
	if n < 0 then invalid_arg "factorial: negative input"
	else if n = 0 then 1
	else n * factorial (n - 1)
(*=> val factorial : int -> int = <fun> *)

let _ = factorial (-1)
(*=> Exception: Invalid_argument "factorial: negative input". *)

(* 
Which is better depends on your context. The strict version catches bugs early;
the permissive version "just works". For a library function with documented
preconditions, the strict version is usually better. For a quick script where
you control all the inputs, the permissive version is fine.
*)