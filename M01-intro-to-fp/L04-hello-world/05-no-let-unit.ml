print_endline "hello"

(* 
This works but as a habit always wrap top-level side-effecting calls in 
`let () = ...`, even in the toplevel (REPL) where you don't strictly need to.
It documents intent and catches accidents.
*)
