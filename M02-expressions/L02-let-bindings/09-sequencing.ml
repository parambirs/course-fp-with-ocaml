(* 
Sequencing with `;`
-------------------

`e1; e2` evaluates `e1`, discards its value, then evaluates `e2`, and the whole
expression takes the value of `e2`.
*)
let _ =
	print_endline "hi";
	6
(*=>
 hi
- : int = 6 
*)

(* 
`e1; e2` is _syntactic sugar_ for `let _ = e1 in e2`.

Because the value of `e1` is thrown away, the compiler expects `e1` to have
type `unit`. If it does not, OCaml issues a _warning_, not an error.
*)
let _ =
	5;
	6
(*=> 
File "/Users/parambirs/Development/src/github.com/parambirs/course-fp-with-ocaml/M02-expressions/L02-let-bindings/09-sequencing.ml", line 23, characters 1-2:
23 | 	5;
     	^
Warning 10 [non-unit-statement]: this expression should have type unit.

- : int = 6 
*)
