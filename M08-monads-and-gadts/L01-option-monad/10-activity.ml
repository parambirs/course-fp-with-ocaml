(* 
The `bind` we wrote chains _one_ option into the next. Use it to combine _two_: 
define `add_opt : int option -> int option -> int option` that returns 
`Some (x + y)` when both inputs are present, and `None` if either is missing. 
Do not re-derive `bind`; use it.
*)
let bind opt f =
  match opt with None -> None | Some x -> f x

let add_opt o1 o2 =
  bind o1 @@ fun x->
  bind o2 @@ fun y ->
  Some (x + y)
(*=> val add_opt : int option -> int option -> int option = <fun> *)

let _ = add_opt (Some 3) (Some 4)
(*=> - : int option = Some 7 *)

let _ = add_opt (Some 3) None
(*=> - : int option = None *)

let _ = add_opt None (Some 4)
(*=> - : int option = None *)
