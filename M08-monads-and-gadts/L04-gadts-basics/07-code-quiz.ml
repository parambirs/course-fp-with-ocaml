(* 
Define a GADT `type _ value` with two constructors `VInt : int -> int value` and 
`VBool : bool -> bool value`. Write `unwrap : type a. a value -> a` that returns 
the underlying value.
*)
type _ value =
  | VInt : int -> int value
  | VBool : bool -> bool value

let unwrap : type a. a value -> a = function
  | VInt n -> n
  | VBool b -> b
