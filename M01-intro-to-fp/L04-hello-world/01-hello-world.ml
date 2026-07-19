let () = print_endline "Hello, world!"

(* 
`let () = ...` is a binding. The pattern on the _left_ of the `=`
is `()` (the empty tuple, also the only value of the `unit` type)

This is the standard idiom for "a side-effecting expression executed at the top
level." The shape is `let () = EXPR` where EXPR is something whose return value
you do not care about (typically a print or a write). It tells anyone reading
your code: this line is here for its effect.
*)

(* 
Compile the program to a binary:
--------------------------------

> ocamlc -o hello 01-hello-world.ml 

> ./hello
Hello, world!

*)