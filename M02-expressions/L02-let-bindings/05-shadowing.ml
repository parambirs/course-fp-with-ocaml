(* 
OCaml lets you reuse a name in a new binding without mutating anything. This is
called **shadowing**.
*)

let x = 1
let x = x + 1
let x = x * 10
(*=> val x : int = 20 *)

(* 
This is _not_ mutation. There is no single cell named `x` that holds successive
values. There are three separate values, all called `x` for the duration of their
existence, with the most recent one being the one you reach when you type `x`.
*)

(* 
Shadowing works for `let ... in` too
*)
let _ =
	let x = 5 in
	let x = x + 5 in
	x
(*=> - : int = 10 *)

(* 
Shadowing is not mutation: closures see the old value
*)
# let x = 1
(*=> val x : int = 1 *)
# let f () = x
(*=> val f : unit -> int = <fun> *)
# let x = 99
(*=> val x : int = 99 *)
# let _ = f ()
(*=> - : int = 1 *)

(* 
If `let` were mutation, `f` would return `99`.

This is the property of _closures_: a function body, at the moment of definition,
captures the bindings that were in scope. The _value_ gets captured, not "the
current meaning of the name".

In a language where `let` actually mutates a cell, the same code would produce
different behaviour. E.g. in Python, a closure captures a _reference_ to the
variable, not its value, so reassignment is visible through the closure.

OCaml's choice (capture the value) is what people mean by _static scoping with
value capture_: it is more predictable, easier to reason about, and matches
what mathematical functions do.
*)

(* 
An aside about garbage collection:
In a language without GC (like C), reusing names by shadowing-style allocation
would leak: every "old" `x` you stopped referring to would still take space. In
OCaml the garbage collector recognizes that nothing reachable refers to the old
`x` and frees it. GC and immutability fit well together: GC makes immutability
cheap, and immutability makes GC's job easier (no in-place updates means no need
for write barriers in the common case).
*)
