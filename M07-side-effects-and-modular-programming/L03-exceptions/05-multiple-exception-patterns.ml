(* 
The `with` clause can list several patterns separated by `|`, one per exception
you want to handle:
*)
let safely f x =
  try Ok (f x) with
  | Failure msg -> Error ("failure: " ^ msg)
  | Invalid_argument msg -> Error ("invalid: " ^ msg)
  | Division_by_zero -> Error "div by zero"
(*=> val safely : ('a -> 'b) -> 'a -> ('b, string) result = <fun> *)

let _ = safely (fun n -> 100 / n) 4
(*=> - : (int, string) result = Ok 25 *)

let _ = safely (fun n -> 100 / n) 0
(*=> - : (int, string) result = Error "div by zero" *)

(* 
Exceptions not listed (e.g., `Stack_overflow`) keep propagating up; the `try`
does not silently swallow them.

A wildcard `| _ -> ...` at the end would catch *every* exception, but this is
almost always a mistake: it hides bugs that would otherwise surface as a crash.
Catch specific exceptions; let unexpected ones propagate.
*)
