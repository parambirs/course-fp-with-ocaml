(* 
The standard library defines two convenience wrappers for the most common case,
where the exception you want to raise is just "something went wrong, here's the
message":
- `failwith s` is exactly `raise (Failure s)`
- `invalid_arg s` is exactly `raise (Invalid_argument s)`

These are just shorthand for `raise` applied to one of the two stdlib-predefined
exception constructors.
*)
let head = function
  | [] -> failwith "head of empty list"
  | x :: _ -> x
(*=> val head : 'a list -> 'a = <fun> *)

let _ = head [ 1; 2; 3 ]
(*=> - : int = 1 *)

(* 
Use the wrappers when the failure is a plain string message; declare a custom
`exception` (like `Negative_input`) when callers will want to _catch_ it
specifically.
*)
