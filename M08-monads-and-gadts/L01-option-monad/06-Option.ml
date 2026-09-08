(* 
`Option.bind` and `Option.map`

The standard library ships these, so you do not write them yourself in real code.
*)
let _ = 
  Option.bind (Some 5) (fun x ->
      if x > 0 then Some (x * 2) else None)
(*=> - : int option = Some 10 *)

let _ = Option.bind None (fun x -> Some (x + 1))
(*=> - : int option = None *)

let _ = Option.map (fun x -> x * 2) (Some 5)
(*=> - : int option = Some 10 *)

(* 
In monad-speak, `map` is the _functor_ operation and `bind` is the stronger
monad operation; `map` can be defined as `bind opt (fun x -> Some (f x))`.
There is also a sibling let-operator, `( let+ )`, for map-only chains where no
new failure is introduced.

In practice, codebases that lean on monads define a small module per monad with
`bind`, `( let* )`, and helpers, then `let open M in` at the top of a function
so the rest reads as plain `let*`. The compiler does not guess which monad you
mean: you choose it by what is in scope, and the type of `let*` is always right
there in front of you.
*)
