(* 
Take the hash table from the activity question: `add : t -> int -> string -> unit`, 
`find : t -> int -> string option`, `remove : t -> int -> unit`, and 
`size : t -> int`. (The right reference is an association list `(int * string) list`: 
it is the simplest finite-map structure, and each operation is one line.) Write 
the harness's `command` variant type, one constructor per operation, and a 
`command_to_string` function that pretty-prints each command for failure 
messages. (`%S` in a `Printf` format prints a string with quotes and escapes.)
*)
type command = 
  | Add of (int * string)
  | Find of int
  | Remove of int
  | Size

let command_to_string = function
  | Add (k, v) -> Printf.sprintf "Add (%d, %S)" k v
  | Find k -> Printf.sprintf "Find %d" k
  | Remove k -> Printf.sprintf "Remove %d" k
  | Size -> "Size"
