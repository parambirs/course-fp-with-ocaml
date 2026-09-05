(* 
Define a module `Stack` with a mutable integer stack: `push : int -> unit`, 
`pop : unit -> int option`, `peek : unit -> int option`.
*)

module Stack = struct
  let top = ref []

  let push n = 
    top := n :: !top

  let pop () = 
    match !top with
    | [] -> None
    | n :: rest -> 
      top := rest;
      Some n
    
  let peek () = 
    match !top with
    | [] -> None
    | n :: _ -> Some n
end
(*=> 
module Stack :
  sig
    val top : '_weak1 list ref
    val push : '_weak1 -> unit
    val pop : unit -> '_weak1 option
    val peek : unit -> '_weak1 option
  end *)

let () = Stack.push 1
let () = Stack.push 2
let () = Stack.push 3

let _ = Stack.peek ()
(*=> - : int option = Some 3 *)

let _ = Stack.pop ()
(*=> - : int option = Some 3 *)

let _ = Stack.pop ()
(*=> - : int option = Some 2 *)

(* 
Notice that the state is a `ref` of an `int list`, held by the module itself.
Every caller of `Stack.push` mutates the same list; there is exactly one stack
in the program.

If you wanted multiple independent stacks, you would either
(a) make the stack a _type_ with operations that take and return stacks, or
(b) provide a constructor `Stack.make()` that returns a fresh ref each time.

The other thing to notice: the `s` ref is visible to outside code. Someone could
write `Stack.s := []` from outside and break the abstraction. Hiding `s` is the
job of a signature (next lecture).
*)
