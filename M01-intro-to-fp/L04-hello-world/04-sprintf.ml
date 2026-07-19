let pi = 3.14159
let radius = 5.0
let area = pi *. radius *. radius
let () = print_endline (Printf.sprintf "area = %.4f" area) (* area = 78.5397 *)

(* `Printf.sprintf` is like `printf` from C, but it returns the formatted string
instead of writing to stdout. *)

(* 
The `Printf` module provides type-safe formatted output: the compiler reads the
format string at compile time, infers the types required by each `%` specifier,
and then checks them against the arguments you pass.
 *)
 let s = Printf.sprintf "%d" 3.14
 (* Error: The constant 3.14 has type float
       but an expression was expected of type int *)

