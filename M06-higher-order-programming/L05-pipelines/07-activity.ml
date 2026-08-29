(* 
Write `is_short : string -> bool`, true exactly when a word has at most 3 letters, 
two ways:

  1. As an explicit lambda `fun w -> ....`
  2. By composing `String.length` with a comparison, using a `compose` helper 
     you define yourself.

Then use it with `List.filter` to keep the short words of a list.
*)
let names = [ "Param"; "Ada"; "Avi"; "Mo"; "Geenu" ]

let is_short = fun s -> String.length s <= 3
(*=> val is_short : string -> bool = <fun> *)

let _ = List.filter is_short names
(*=> - : string list = ["Ada"; "Avi"; "Mo"] *)

let compose f g x = f (g x)
let is_short' = compose ((>=) 3) String.length
(*=> val is_short' : string -> bool = <fun> *)

let _ = List.filter is_short' names
(*=> - : string list = ["Ada"; "Avi"; "Mo"] *)