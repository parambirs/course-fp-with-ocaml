(* 
`map` is a *pattern*, not just a list function. *Any* container-like type that 
"holds" elements can have its own `map`.

OCaml's `option` type is the simplest example after lists. An `'a option` is
either `None` (no value) or `Some x` (a value of type `'a`). The standard library
provides `Option.map`:
*)
let _ = Option.map (fun x -> x + 1) (Some 5)
(*=> - : int option = Some 6 *)

let _ = Option.map (fun x -> x + 1) None
(*=> - : int option = None *)

(* 
The function is applied to the contained value (`Some 6`). For `None`, there is
no contained value, so the function is not called and the `None` passes through.
*)
