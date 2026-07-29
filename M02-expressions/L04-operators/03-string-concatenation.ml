(* 
Strings concatenate with `^`, not `+`
*)
let _ = "first" ^ " " ^ "second"
(*=> - : string = "first second" *)

(* 
`^` is right-associative: `"a" ^ "b" ^ "c"` parses as `"a" ^ ("b" ^ "c")`.

This matters for performance on long chains: right association means the leftmost
strings are concatenated last, so each intermediate result keeps growing. For a
few strings, fine. For many, use `String.concat`. `String.concat sep xs` joins
the elements of `xs` with `sep` between them. It allocates the result string
once, of exactly the right size; it is dramatically faster than ^-chaining when
you have dozens or hundreds of pieces.
*)
let _ = String.concat ", " [ "apple"; "banana"; "cherry" ]
(*=> - : string = "apple, banana, cherry" *)

(* 
For formatted output, `Printf.sprintf` is the standard tool.
*)
let _ = Printf.sprintf "value: %d" 5
(*=> - : string = "value: 5" *)