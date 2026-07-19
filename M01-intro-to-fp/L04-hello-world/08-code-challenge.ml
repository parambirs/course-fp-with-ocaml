(* Define `make_greeting : string -> string` that returns the string `hello, NAME!`, 
where `NAME` is the function's argument. The provided `greet` prints that string 
on its own line. The tests check the exact string, so mind the comma, the space, 
and the !. *)

let make_greeting name = "hello, " ^ name ^ "!"

let greet name = print_endline (make_greeting name)

let () = greet "Parambir"
