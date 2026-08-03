(* 
In OCaml, a function is a _value_, the same way `42` and `"hello"` are values.
You can name a function with `let`, pass it as an argument to another function,
return it from a function, and store it in a data structure.
*)

(* 
There are two ways to define a function. `let name args = body` is the everyday 
form.
*)
let double x = x + x
(*=> val double : int -> int = <fun> *)

let double = fun x -> x + x
(*=> val double : int -> int = <fun> *)

(* 
Anonymous functions
-------------------

The expression `fun x -> x + x` is an _anonymous function_. In other language
traditions this is called a `lambda` (after Alonzo Church's lambda calculus,
the mathematical foundation of functional programming). 

`fun x -> x + x` is, all on its own, a value. It has a type (`int -> int`). It
can be bound to a name with `let`. It can be passed to another function. It can
be returned from a function. It can sit in a list.

The shorthand `let double x = x + x` is _syntactic sugar_ for 
`let double = fun x -> x + x`. The compiler treats them as identical.

Use the shorthand for named functions; use the explicit `fun` form for functions
you do not want to name (one-off computations passed to a higher-order function,
for instance).
*)

(* 
`fun x -> e` is the expression form. It's a value of function type.
*)
let _ = fun x -> x + 1
(*=> - : int -> int = <fun> *)

(* 
We could apply it on the spot:
*)
let _ = (fun x -> x + 1) 7
(*=> - : int = 8 *)

(* 
Multiple parameters
-------------------

Three ways to write the same function:
*)
let add x y = x + y
(*=> val add : int -> int -> int = <fun> *)

let add' = fun x y -> x + y
(*=> val add' : int -> int -> int = <fun> *)

let add'' = fun x -> fun y -> x + y
(*=> val add'' : int -> int -> int = <fun> *)

(* 
All three define the same function. The third form makes this explicit: a "two-
argument function" in OCaml is really a _one-argument function that returns
another one-argument function_. This is called _currying_ (after Haskell Curry,
the same person Haskell is named for).

`let add x y = ...` desugars to the curried form.
*)

(* 
Functions are values you can name
---------------------------------
*)
let plus_one = fun x -> x + 1
(*=> val plus_one : int -> int = <fun> *)

let double = fun x -> x * 2
(*=> val double : int -> int = <fun> *)

let triple = fun x -> x * 3
(*=> val triple : int -> int = <fun> *)

let _ = plus_one 5
(*=> - : int = 6 *)

let _ = double 5
(*=> - : int = 10 *)

let _ = triple 5
(*=> - : int = 15 *)

(* 
The shape is identical to `let pi = 3.14`, or `let greeting = "hello"`: a name
bound to a value. The only difference is that the _value_ happens to be a 
function. The language does not distinguish.

A _thunk_ is a function whose parameter is the unit value `()`. Its type is
`unit -> 'a` for some `'a`. The body runs not when the thunk is defined, but
each time you call it with `()`.
*)
let greet () = "hello"
(*=> val greet : unit -> string = <fun> *)

let _ = greet
(*=> - : unit -> string = <fun> *)

let _ = greet ()
(*=> - : string = "hello" *)

(* 
Each application re-runs the body. The thunk is the canonical way to bundle a
computation as a value and decide _later_ when to perform it. E.g. a stream's
tail is a `unit -> 'a stream` thunk.
*)
