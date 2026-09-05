(* 
open brings names into scope.

If you find yourself writing `Greet.hello` and `Greet.goodbye` repeatedly in
a block of code, you can _open_ the module to drop the prefix.
*)
module Greet = struct
  let hello name = "hello, " ^ name
  let goodbye name = "goodbye, " ^ name
end

let _ =
  let open Greet in
  hello "alice" ^ "; " ^ goodbye "alice"
(*=> - : string = "hello, alice; goodbye, alice" *)

(* 
- `let open M in expr` opens `M` inside `expr` only.
- Outside, `Greet` is still required as a prefix.
- This is called the _local open_.
- Preferred over the global `open M` because it makes the scope of the open
  visible.
*)

(* 
The other open form is `open M` at the top level of a file or module, which
brings every name from `M` into scope for the rest of the file. For small
modules, this is fine. For large modules (open `List`, open `Stdlib`), it can 
hide where a name comes from.
*)

(*
There is a middle form, `M.(expr)`, which opens `M` in just the parenthesised
expression.
*)
let _ = String.(length "x" + length "yy")
(*=> - : int = 3 *)

let _ = List.[ 1; 2; 3 ]  (* unnecessary here (lists are top-level), but shows the syntax *)
(*=> - : int List.t = [1; 2; 3] *)

let _ = List.(map (fun x -> x * 2) [ 1; 2; 3 ])
(*=> - : int list = [2; 4; 6] *)
