(* 
Two forms of `let`:
- `let x = e1 in e2`: local to an expression
- `let x = e`: top-level definition, visible to the rest of the file.

Naming a value lets you compute it once and use it many times; naming an 
intermediate result lets you break a long calculation into readable steps.

Almost every line of OCaml has a `let` in it.
*)

(* 
`let ... in expression`
-----------------------

		let x = e1 in e2

- x: the bound identifier
- e1: the _binding expression_ that supplies the value
- e2: the _body_ in which x is in scope.
- The whole form is _itself_ an expression.
*)

let _ =
	let y = 5 in
	y + 5
(*=> - : int = 10 *)
(* Outside the `in`, `y` does not exist. *)


(* 
Top-level `let` (a definition)
------------------------------

		let x = e

Read as "let x = e in _the rest of the program_". "Rest of the program" is 
everything that follows in the same file (or in the toplevel session).
*)

let a = "Hello"
(*=> val a : string = "Hello" *)
let b = "World"
(*=> val b : string = "World" *)
let c = a ^ " " ^ b
(*=> val c : string = "Hello World" *)
