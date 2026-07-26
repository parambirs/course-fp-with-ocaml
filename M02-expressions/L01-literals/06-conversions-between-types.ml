(* 
OCaml will not auto-convert between numeric types, between `bool` and `int`, or
between `char` and `string`. The stdlib provides explicit conversion functions
wherever they make sense:
*)
let _ = string_of_int 42
(*=> - : string = "42" *)

let _ = float_of_int 7
(*=> - : float = 7. *)

let _ = int_of_float 3.7
(*=> - : int = 3 	truncates toward zero *)

let _ = int_of_string "123"
(*=> - : int = 123 *)

let _ = string_of_bool true
(*=> - : string = "true" *)

(* 
The functions that parse from a string (`int_of_string`, `float_of_string`,
`bool_of_string`) raise an exception if the string does not represent a value
of that type.
*)
