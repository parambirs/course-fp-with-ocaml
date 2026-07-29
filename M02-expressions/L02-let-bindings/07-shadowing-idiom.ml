(* 
Idiom: shadowing for step-by-step transformations

A common idiom is to transform a value through several steps and rebind the same
name at each step. This reads top-to-bottom like a procedure, but it is a single
expression with three nested `let ... in`s
*)
let _ =
	let s = "  Hello World   " in
	let s = String.trim s in
	let s = String.lowercase_ascii s in
	s
(*=> - : string = "hello world" *)

(* 
You can name each step descriptively instead of shadowing:
*)
let _ =
	let raw = "  Hello World   " in
	let trimmed = String.trim raw in
	let lowered = String.lowercase_ascii trimmed in
	lowered
(*=> - : string = "hello world" *)

(* 
Whether you prefer shadowing or distinct names is taste. The shadowing version
emphasizes "this is one value being transformed"; the descriptive version names
what each intermediate is.
*)
