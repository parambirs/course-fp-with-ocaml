(* 
A `try` is just an expression, so you can nest one inside the body of another.
*)
let parse_and_divide sa sb =
  try
    let a = try int_of_string sa with Failure _ -> 0 in
    let b = int_of_string sb in
    a / b
  with
  | Failure _ -> -1
  | Division_by_zero -> -2
(*=> val parse_and_divide : string -> string -> int = <fun> *)

let _ = parse_and_divide "10" "2"
(*=> - : int = 5 *)

let _ = parse_and_divide "oops" "2"
(*=> - : int = 0 *)

let _ = parse_and_divide "10" "oops"
(*=> - : int = -1 *)

let _ = parse_and_divide "10" "0"
(*=> - : int = -2 *)
