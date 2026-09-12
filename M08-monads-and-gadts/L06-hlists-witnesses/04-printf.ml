(* 
OCaml's `Printf.printf` (and its `Format` cousin) work by exactly this mechanism,
but the witness list is encoded inside the format string. When you write
`Printf.printf "%d %s %b\n"`, the compiler parses the format string into a
witness list of essentially the same shape

    TyCons (T_int, TyCons (T_string, TyCons (T_bool, TyNil)))

and uses it to insist on `int -> string -> bool -> unit` as the type of the
remaining call.
*)
let _ =
  Printf.printf "%d %s %b\n" 42 "hi" true
(*=> 42 hi true *)

let _ =
  Printf.printf "%d %s %b\n" 42 true "hi" 
(*=> 
17 |   Printf.printf "%d %s %b\n" 42 true "hi" 
                                     ^^^^
Error: This expression should not be a boolean literal, the expected type is
       string *)
       