(* 
Sometimes `None` is not informative enough; the caller wants to know *why* a 
function failed. The standard library provides a two-parameter variant for that:

	type ('a, 'e) result = Ok of 'a | Error of 'e

A `result` value is either `Ok v` (success, carrying a value of type `'a`) or
`Error e` (failure, carrying a value of type `'e`). The error payload is typically
a string with a human-readable message, but it can be any type: a structured
error variant, an exception, a status code.
*)
let r1 = Ok 42
(*=> val r1 : (int, 'a) result = Ok 42 *)

let r1 : (int, string) result = Ok 42
(*=> val r1 : (int, string) result = Ok 42 *)

let r2 = Error "not an int"
(*=> val r2 : ('a, string) result = Error "not an int" *)

let r2 : (int, string) result = Error "not an int"
(* val r2 : (int, string) result = Error "not an int" *)

(* 
The choice between `option` and `result` is about what the caller needs. If the
only sensible response to failure is "use a default" or "give up", `option` is
enough. If the caller might distinguish among kinds of failures ("user gave bad
input" vs. "the disk is full" vs. "network timed out"), `result` lets you carry
that information through.
*)
