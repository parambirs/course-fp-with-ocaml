(* 
An OCaml program is, at the top level, a sequence of `let` bindings,
evaluated in order from top to bottom.
*)

let greeting = "Hello, "
let name = "Parambir"
let () = print_endline (greeting ^ name)

(* Each later binding can refer to names introduced by earlier ones. *)