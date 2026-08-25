(* 
Functions are *first-class values* in OCaml: a function is a value the same way
`42` is a value, with the same rights to be named, passed around, returned from
another function, or dropped into a data structure.
- `let plus_one = fun x -> x + 1` looks like a perfectly ordinary `let` binding
- `make adder 5` returns a brand new function value
- `apply_twice f x` takes a function as an argument

A *higher-order function* is one that does either of two things: it takes a function
as an argument, or it returns a function as its result. (Most of the interesting
ones do both.) 

Once you have higher-order functions, you can extract the *pattern* of a computation
from the *details* it operates on, parameterise the pattern by the details, and
reuse the same pattern across dozens of concrete computations.
*)

(* 
A function that takes a function.

Suppose we want a function that applies its argument twice:
*)
let twice f x = f (f x)
(*=> val twice : ('a -> 'a) -> 'a -> 'a = <fun> *)

let _ = twice (fun n -> n + 3) 10
(*=> - : int = 16 *)

let _ = twice (fun s -> "(" ^ s ^ ")") "x"
(*=> - : string = "((x))" *)

(* 
The same `twice` works for both types because its type is _polymorphic_: 
`('a -> 'a) -> 'a -> 'a`. As long as the function we pass maps a type to itself,
`twice` will apply it twice to a value of that type and return a value of that
same type.

Unlike Java or C++, in OCaml, polymorphism is the default and a single definition 
handles every type. Templates in C++ and generics in Java give you something
similar, but the OCaml version reads as plain OCaml rather than as a separately-
defined template language.
*)

(* 
A function that returns a function
*)
let make_adder n = fun x -> x + n
(*=> val make_adder : int -> int -> int = <fun> *)

let plus_five = make_adder 5
(*=> val plus_five : int -> int = <fun> *)

let plus_ten = make_adder 10
(*=> val plus_ten : int -> int = <fun> *)

let _ = plus_five 1
(*=> - : int = 6 *)

let _ = plus_ten 1
(*=> - : int = 11 *)

(* 
Different calls to `make_adder` produce _different_ functions, each with its
own captured `n`. This is the mechanism that makes higher-order programming
practical: a function returned from another function is not a stripped-down
code pointer but a full value carrying whatever local state it needs.
*)
