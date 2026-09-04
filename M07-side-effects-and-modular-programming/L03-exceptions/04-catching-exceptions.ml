(* 
Catching exceptions: `try ... with`

`try ... with` is an _expression_. The general shape is:

    try
      EXPR
    with
    | PATTERN_1 -> HANDLER_1
    | PATTERN_2 -> HANDLER_2
    | ...
    | PATTERN_N -> HANDLER_N

If no `PATTERN_i` matches, the exception keeps propagating up the call stack.

The `with` clauses are real patterns: they match on the exception constructor,
can bind the payload, and can use or-patterns and the wildcard `_`.

The type rule
-------------

Because `try ... with` is one expression, OCaml needs to give _the whole thing_
a single type. The rule is:
- `EXPR` has some type `T`
- Every `HANDLER_i` must also have type `T`.

Then, the whole `try` expression has type `T`. If any handler returns a different
type, the compiler rejects the whole `try`.
*)
let safe_head xs =
  try Some(List.hd xs) with Failure _ -> None
(*=> val safe_head : 'a list -> 'a option = <fun> *)

let _ = safe_head [ 1; 2; 3 ]
(*=> - : int option = Some 1 *)

let _ = safe_head []
(*=> - : 'a option = None *)
