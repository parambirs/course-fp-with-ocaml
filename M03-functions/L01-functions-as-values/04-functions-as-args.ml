(* 
Functions can be passed as arguments
*)
let apply_twice f x = f (f x)
(*=> val apply_twice : ('a -> 'a) -> 'a -> 'a = <fun> *)

let _ = apply_twice (fun x -> x + 1) 5
(*=> - : int = 7 *)

let double x = x * 2
(*=> val double : int -> int = <fun> *)

let _ = apply_twice double 5
(* - : int = 20 *)

(* 
The `'a` is a type variable: it stands for "some type, the same one in each 
occurrence". 

A function whose type contains type variables is called _polymorphic_: it works
at every choice of `'a`, with no special-casing per type. The same `apply_twice`
works for `int -> int` functions, `float -> float` functions, `string -> string`
functions, etc.

Read `'a -> 'a` as "any type to itself".
*)

let nums = [ 1; 2; 3; 4; 5 ]
(*=> val nums : int list = [1; 2; 3; 4; 5] *)

let _ = List.map (fun x -> x * x) nums
(*=> - : int list = [1; 4; 9; 16; 25] *)

(* 
`List.map` is the standard library function that applies a function to every
element of a list. 

Without anonymous functions, you would have to invent a name for this little
computation:
*)
let square x = x * x
(*=> val square : int -> int = <fun> *)
let _ = List.map square nums
(*=> - : int list = [1; 4; 9; 16; 25] *)

(* 
Both are fine. The anonymous-function form is shorter and keeps the logic close
to where it is used; the named form is reusable elsewhere. Idiomatic OCaml
leans toward anonymous functions for small, single-use functions.
*)
