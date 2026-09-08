(* 
`let*` is not magic

_Ordinary_ `let` works the same way. 

Name reverse application `flip` (so `flip a f` = f a`): then `let x = e in rest`
is `flip e (fun x -> rest)`, and `let*` has the _identical_ shape, swapping
`flip` for `bind`:

    let  x = e in rest     is     flip e (fun x -> rest)
    let* x = e in rest     is     bind e (fun x -> rest)

`flip` just hands the value to the continuation; `bind` does that _and_ the
monad's work (for `option`, the `None` short-circuit).
*)
