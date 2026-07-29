(* 
In OCaml, `if`/`then`/`else` is an _expression_ that has a value, not a _statement_
that just runs something. The cost is a single rule: both branches must produce
values of the same type.

Some C-family languages have a _ternary_ operator `cond ? a : b` that _is_ an
expression, returning either `a` or `b`. But it is awkward to nest.
*)
let abs_val x = if x < 0 then -x else x
(*=> val abs_val : int -> int = <fun> *)

let _ = print_endline (if true then "yes" else "no")
(*=> yes
- : unit = () *)

let nat =
	let n = 7 in
	if n >= 0 then n else 0
(*=> val nat : int = 7 *)

(* 
The shape and type rule:
	
	if e1 then e2 else e3
- e1 is the condition: it must have type `bool`
- e2 is the then-branch: it has some type `t`
- e3 is the else-branch: it must have the _same_ type `t`
- the whole expression has type `t`
*)
let _ = if true then 13 else 14
(*=> - : int = 13 *)

(* let _ = if true then 13 else 13.4 *)
(*=> Error: The constant 13.4 has type float
       but an expression was expected of type int *)
(* 
The branches return different types: `int` in one case, `float` in the other.
The compiler cannot assign a _single_ type to the whole `if`-expression. If it
accepted the program, the type would depend on which branch ran at runtime:
dynamic, not static. This goes against the entire point of static typing (a
program's types are known before it runs).

The fix is to bring both branches to the same type. Either both `float`s, or both
`int`s. The compiler will not pick for you.
*)
let _ = if true then 13.0 else 13.4
(*=> - : float = 13. *)
let _ = if true then 13 else int_of_float 13.4
(*=> - : int = 13 *)
