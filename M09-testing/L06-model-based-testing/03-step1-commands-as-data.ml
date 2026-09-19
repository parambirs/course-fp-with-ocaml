(* 
Step 1: commands as data
*)
type command = Enqueue of int | Dequeue | Size

(* 
A pretty-printer comes with it, because QCheck's failure messages will show
command sequences;
*)
let command_to_string = function
  | Enqueue x -> Printf.sprintf "Enqueue %d" x
  | Dequeue -> "Dequeue"
  | Size -> "Size"



(* 
- One constructor per public operation.
- A test input is now a _value_: a `command list`
    - generatable, printable, shrinkable.
- `create` is not a command
    - it is the fresh start of every test.
- The printer feeds failure messages.
*)
