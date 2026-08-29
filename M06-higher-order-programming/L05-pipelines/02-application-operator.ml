(* 
The application operator `@@`

`f @@ x` is `f x`, with low precedence and right-associativity. It lets you avoid
parens _on the right_ of a function call when the argument is a long expression.
*)
let _ = print_endline @@ string_of_int 42
let _ = print_endline (string_of_int 42)
(*=>
42
- : unit = ()  *)

(* 
- `f @@ g @@ h x` parses as `f (g (h x))`
- Use `@@` when the alternative is `(f x)` with parens around a long expression

Use it sparingly: in most code, `|>` is the more readable form because it matches
the direction of data flow.
*)

(* 
`(f x)` can be written as `x |> f` or `f @@ x`

`f (g x)` can be written as `x |> g |> f` or `f @@ g x`
*)
