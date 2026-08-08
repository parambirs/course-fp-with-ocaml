(* 
A recursive function is one that calls itself. 

In a language without mutable loop variables, recursion is the main way to 
"do something N times" or "walk through a structure".

In OCaml, recursion replaces most uses of `for`/`while` loops. That sounds
expensive (function calls for a loop?), but recursion in OCaml is cheap, and
the compiler is good at translating the natural recursive style into efficient
code.

A `for` loop exists in OCaml but is rarely used.

Every recursive function has the same three-part shape:
- one or more _base cases_ (direct answer, no recursion)
- a _recursive case_ on a smaller input
- termination: the smaller input approaches a base case
*)

(* 
Factorial:
`0!` is `1`
`n!` for positive `n` is `n * (n-1)`
*)
let rec factorial n =
	if n = 0 then 1 else n * factorial (n - 1)
(*=> val factorial : int -> int = <fun> *)

let _ = factorial 5
(*=> - : int = 120 *)

(* 
Three things to notice:
- The keyword `rec`: without it, `factorial` isn't in scope in its body.
- The base case `if n = 0 then 1`: without one, recursion never stops.
- The recursive case `n * factorial (n-1)`: refers back to the function on a
	_smaller_ argument.


Inside a plain `let f = ...`, the name `f` isn't yet in scope. `let rec` brings
the name into scope inside the body. Use `let rec` when the function refers to
itself.

Why `let rec` and not just `let`?
---------------------------------
The default for `let` is "right-hand side sees the outer scope". If `let` brought 
the new name into scope eagerly, `let x = x = 1` would mean something different 
(an infinite loop trying to reference itself). 

`let rec` overrides this: it says "yes, the name _is_ in scope inside the body
too, because the function needs to call itself." Also, the keyword is a small
but important signal: any reader sees `let rec` and knows this function is 
recursive, before reading the body.
*)