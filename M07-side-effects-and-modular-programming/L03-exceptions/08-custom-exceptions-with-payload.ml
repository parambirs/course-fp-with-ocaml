(* 
Custom exceptions can also _carry a payload_, declared with the `of` keyword
the same way as a variant constructor with arguments:
*)
exception 
  Parse_error of string * int   (* message, line number *)

let parse_int_field s =
  try int_of_string s
  with Failure _ ->
    raise (Parse_error ("not an int: " ^ s, 7))
(*=> val parse_int_field : string -> int = <fun> *)

let _ =
  try parse_int_field "42"
  with Parse_error (msg, line) ->
    Printf.printf "line: %d: %s\n" line msg;
    0
(*=> - : int = 42 *)

let _ =
  try parse_int_field "oops"
  with Parse_error (msg, line) ->
    Printf.printf "line: %d: %s\n" line msg;
    0
(*=>
line: 7: not an int: oops
- : int = 0  *)
