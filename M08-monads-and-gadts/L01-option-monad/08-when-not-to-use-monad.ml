module Opt = struct
  let return x = Some x

  let bind opt f =
    match opt with None -> None | Some x -> f x

  let ( let* ) = bind
end

open Opt

(* 
When not to use a monad

A monad is overkill for a single optional step. The plain `match` is shorter
and just as clear:
*)
let _ = 
  match int_of_string_opt "frog" with
  | Some n -> n * 2
  | None -> 0
(*=> - : int = 0 *)

let _ =
  let* n = int_of_string_opt "frog" in
  Some (n * 2)
(*=> - : int option = None *)

(* 
- Reach for `let*` at **three or more** sequential optional steps.
- Below three, the `match` is shorter and equally clear.

Three is just a rule of thumb. E.g. if you find yourself indenting past column
50 to handle a third level of `None`, switch to `let*`.
*)
