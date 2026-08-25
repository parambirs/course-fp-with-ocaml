(* 
A closure captures values *at the time the function is created*, not names that
get re-looked-up later.
*)
let n = 10
let f = fun x -> x + n
let n = 99
let _ = f 1
(*=> - : int = 11 *)

(* 
`f 1` is `11`, not `100`. When `f` was defined, the binding for `n` in scope was
`n = 10`; the closure captured that value. The later `let n = 99` shadows the
outer `n` for code written *after* it, but does not retroactively update what
`f` saw. Closures freeze the environment at the moment of creation.

Functions returned from `make_adder` work the same way: the captured `n` is 
whatever it was when that particular function was created. Each `make_adder`
call creates an independent closure with its own captured `n`.
*)
