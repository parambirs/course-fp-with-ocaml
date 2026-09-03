(* 
You mark a record field `mutable` when you want to update it in place after the
record has been constructed.
*)
type counter = { mutable n : int; name : string }
(*=> type counter = { mutable n : int; name : string; } *)

let c = { n = 0; name = "visits" }
(*=> val c : counter = {n = 0; name = "visits"} *)

let () = c.n <- c.n + 1
let () = c.n <- c.n + 1

let _ = c.n
(*=> - : int = 2 *)

let _ = c.name
(*=> - : string = "visits" *)

(* 
Only fields marked `mutable` can be updated: trying to write `c.name <- "x"`
would be a _compile-time error_. 

The `<-` operator is the field-assignment operator. It takes a field-access
expression on the left and a new value on the right, and produces `unit`.
*)

type buffer = {
  capacity : int;             (* fixed at creation *)
  mutable size : int;         (* changes as we push *)
  mutable contents : string;  (* changes as we push *)
}
