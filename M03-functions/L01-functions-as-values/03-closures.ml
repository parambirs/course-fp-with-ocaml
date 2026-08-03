(* 
A function value remembers its environment. 
*)
let make_adder n = fun x -> x + n
(*=> val make_adder : int -> int -> int = <fun> *)

let plus_five = make_adder 5
(*=> val plus_five : int -> int = <fun> *)

let _ = plus_five 100
(*=> - : int = 105 *)

(* 
When `plus_five 3` runs, the body is `x + n`. The parameter `x` is bound to `3`.
But where does `n` come from? It is not a parameter of `plus_five`. It was a 
parameter of `make_adder`, and `make_adder` has long since returned.

The answer is that the function `plus_five` does not just hold "the function body";
it also holds a record of "what `n` was when this function was created". The
value `n = 5` was _captured_ by the function at the moment of its creation. Such
a function-value-with-captured-environment is called a _closure_. The closure
ensures that `plus_five` keeps working even after `make_adder` has returned and
its activation frame is gone.
*)

(* 
What is a closure?

A name that appears in a function's body but is not bound by the function's 
parameters or by any `let` inside the body is called a _free variable_ of the
function. When the function is created at runtime, OCaml records the current
value of each free variable into the function value itself; this recording step
is called _capture_, and the table of captured values is called the _environment
of the closure_. A _closure_, then, is a function value paired with its
environment.
*)

(* 
One free variable:
The inner `fun x -> x + n` has parameter `x` and one free variable `n`. Each 
call `make_adder k` returns a closure whose environment contains `n = k`.
*)
let make_adder n = fun x -> x + n
(*=> val make_adder : int -> int -> int = <fun> *)

(* 
Two free variables:
The inner `fun x -> ...` has parameter `x` and two free variables, `lo` and `hi`.
*)
let between lo hi = fun x -> lo <= x && x <= hi
(*=> val between : 'a -> 'a -> 'a -> bool = <fun> *)

let _ = between 0 10
(*=> - : int -> bool = <fun> *)
(* 
`between 0 10` returns a closure whose environment contains `lo = 0` and `hi = 10`;
that closure then takes one `int` and returns a `bool`
*)

(* 
A function with no free variables (`fun x -> x + 1`) is still a closure, just 
with an empty environment.
*)

(* 
Closures capture values, not names.
The capture is of _values at the time of creation_, not of names that get looked
up later.
*)
let n = 10
(*=> val n : int = 10 *)
let f = fun x -> x + n
(*=> val f : int -> int = <fun> *)
let n = 99
(*=> val n : int = 99 *)
let _ = f 1
(*=> - : int = 11 *)
(* 
The closure captured `n = 10` when `f` was defined; the later `let n = 99`
shadows the outer `n` but does not change the value `f` saw.

OCaml uses _static scoping with value capture_: the binding that was in scope
when `f` was defined is the one `f` uses, forever.
*)
