(* 
The three shapes for "this might fail":
*)
let table = [ ("a", 10); ("b", 20); ("c", 30) ]
(*=> val table : (string * int) list = [("a", 10); ("b", 20); ("c", 30)] *)

let find_x key = List.assoc key table
(*=> val find_x : string -> int = <fun> *)

let find_x_opt key = List.assoc_opt key table
(*=> val find_x_opt : string -> int option = <fun> *)

let find_x_result key =
  match List.assoc_opt key table with
  | Some v -> Ok v
  | None -> Error ("no such key: " ^ key)
(*=> val find_x_result : string -> (int, string) result = <fun> *)

let _ = find_x "b"
(*=> - : int = 20 *)

let _ = find_x_opt "b"
(*=> - : int option = Some 20 *)

let _ = find_x_opt "z"
(*=> - : int option = None *)

let _ = find_x_result "z"
(*=> - : (int, string) result = Error "no such key: z" *)

let _ = find_x "z"
(*=> Exception: Not_found. *)

(* 
Raise: Cheapest at call site: the caller writes `let x = find_x "key"` and uses
  `x` directly. The cost is that the _type_ says nothing about failure. A reader
  of type cannot tell whether the function might raise. The compiler will not
  warn a caller that forgot to handle the failure.

Option: The failure is in the type. The caller is forced to pattern-match on
  `Some` and `None`. The cost is two things: every call site is slightly more
  code, and the failure carries no information.

Result: The same as option, but the failure side has a payload: an error message,
  an error code, a structured error variant. Best when the caller might want to 
  log or recover based on what went wrong.
*)

(* 
The OCaml standard library follows a clear convention: any function that raises
an exception on failure comes in a paired form that returns `option`, with the
suffix `_opt`. 

So `List.find` raises `Not_found`; `List.find_opt` returns `None`.
`List.assoc` raises `Not_found`; `List.assoc_opt` returns `None`.
`Hashtbl.find` raises; `Hashtbl.find_opt` returns.

The convention extends to types: the raising form usually exists for historical
reasons, and the `_opt` form is the one to prefer in new code.

The naming `_opt` suffix is the OCaml convention; expect to see it everywhere.
*)
