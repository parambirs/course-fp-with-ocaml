(* A common need: do several side-effecting things in order. The OCaml operator
for this is `;`. It sequences two expressions: evaluate the first (which must
have type `unit`), then evaluate the second, and the whole expression has the
type of the second. *)

let square x = x * x
let cube x = x * x * x

let () =
	Printf.printf "square 5 = %d\n" (square 5);
	Printf.printf "cube 5   = %d\n" (cube 5);
	Printf.printf "square 5 + cube 5 = %d\n"
		(square 5 + cube 5)

(* 
The left operand of `;` has to be `unit`. If you write `e1; e2` where `e1`
does not have type `unit`, the compiler warns you: "this expression should have
type unit". The warning exists because semicolon-sequencing is _for_ side effects;
if `e1` produces a value that is not `unit`, you are throwing that value away,
which is almost always a mistake. 

If you genuinely want to throw a non-unit value away, use `ignore e1; e2`. The
`ignore` function takes anything and returns `()`, suppressing the warning.
*)

(*
`;` versus `;;`

- `;` (single) sequences side-effecting expressions; left side must be `unit`.
- `;;` (double) separates top-level definitions. The REPL (toplevel) also uses
it as "end of input; evaluate now".
	- Grammatical in `.ml` files but redundant; idiomatic code omits it.
*)