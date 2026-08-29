(* 
Write `longest : string list -> string option` that returns the longest string 
in a list, or `None` for an empty list. If several strings share the greatest 
length, return the _first_ of them. Use `List.fold_left` with `String.length`. 
(Hint: the accumulator is a string option.)
*)
let longest xs =
  List.fold_left 
    (fun acc x -> match acc with
    | None -> Some x
    | Some s -> Some (if String.length x > String.length s then x else s)) 
    None xs
(*=> val longest : string list -> string option = <fun> *)
