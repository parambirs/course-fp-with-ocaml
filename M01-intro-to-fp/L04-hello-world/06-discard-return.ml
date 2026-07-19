(* If you ever genuinely want to _discard_ a non-unit value at the top level,
the idiom is 
`let _ = EXPR` 

The `_` pattern matches anything and the compiler does not complain about the 
type. This is fine for discarding the result of a function whose effect you
wanted but whose return value you do not need.
*)
let _ = 42
