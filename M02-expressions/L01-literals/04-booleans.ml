(* 
The `bool` type has exactly two values: `true` and `false`. There is no concept
of "truthy" values like Python's `0` or `""`. As with numeric operators, this is
OCaml again preferring more syntax over more ambiguity: when you read `if e then 
...`, you know `e` evaluates to one of two values.

Note: this seems very similar to how booleans work in Java.

The boolean operators are `&&` for conjunction, `||` for disjunction, and `not`
for negation. 

The comparison operators `=`, `<>`, `<`, `<=`, `>`, `>=` all return `bool`.

`=` is equality, `<>` is inequality. 

Use `=` for equality, the way you would use `==` in C or Java.
*)

let _ = true && false
(*=> - : bool = false *)

let _ = true || false
(*=> - : bool = true *)

let _ = not true
(*=> - : bool = false *)

let _ = 3 < 5 && 5 < 10
(*=> - : bool = true *)

let _ = "apple" = "apple"
(*=> - : bool = true *)

let _ = "apple" <> "banana"
(*=> - : bool = true *)

(* 
Both `&&` and `||` _short-circuit_ (as in C and Java): `&&` evaluates its right
argument only if the left was `true`, and `||` evaluates its right only if the 
left was `false`. This lets you safely write things like `x <> 0 && y/x > 1`.
*)
