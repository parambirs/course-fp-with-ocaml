(* OCaml's boolean type is `bool` with the values `true` and `false`. Comparison
operators return `bool`. *)
1 < 2
(*=> - : bool = true *)

(* The full set: 
`<`, `<=`, `>`, `>=` for ordering,
`=` for equality,
`<>` for inequality
*)

"apple" = "apple"
(*=> - : bool = true *)

(* Note that this is `=`, not `==`. 
In OCaml, `=` is _structural equality_: it compares values by content, recursively.
This is the operator you almost always want.

There is also `==`, which is _physical_ equality (pointer comparison). 

The short version is: do not use `==` unless you are sure you specifically want
pointer comparison. Mixing them up compiles fine and silently returns the wrong
answer, which is why it tops the list of beginner gotchas.

The companion negation is `<>` for structural inequality and `!=` for physical
inequality.
 *)

"apple" == "apple"
(*=> - : bool = false *)

true && (false || true)
(*=> - : bool = true *)

(* `&&` and `||` short-circuit, as in C and Java. The right argument is only
evaluated if needed. *)
