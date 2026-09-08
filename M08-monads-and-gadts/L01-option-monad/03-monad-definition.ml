(* 
Monad definition: A monad is a type plus two operations. 

Concretely for `option`:
*)
module Opt = struct
  let return x = Some x

  let bind opt f =
    match opt with None -> None | Some x -> f x

  let ( let* ) = bind
end

(* 
Two functions and one operator alias:
- `return : 'a -> 'a option`. Lift a plain value into the option world (just `Some`).
- `bind : 'a option -> ('a -> 'b option) -> 'b option`. Sequence two optional steps.
- `let*` is `bind` under a syntactic-sugar name.

`return` (sometimes called `pure`) is the trivial way to put a plain value into
the option world. It earns a name because it is part of the monad _interface_:
anything claiming to be a monad provides `return` and `bind`, and the rest of
the code can pretend not to know which monad it is using.

The line `let ( let* ) = bind` turns on the sugar. The identifier `( let* )` is
a _let-operator_ (an OCaml feature since 4.08). Any identifier `let X` whose `X`
starts with a punctuation character can be bound to a function; once it is in
scope, the compiler treats `let* x = e in rest` as sugar for 
`( let* ) e (fun x -> rest)`, which is `bind e (fun x -> rest)`. That single
rewrite rule is the whole feature.
*)
