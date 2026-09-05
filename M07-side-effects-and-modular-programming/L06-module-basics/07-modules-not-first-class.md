# Modules are not first-class

You cannot pass a module as an argument to a regular function. You cannot store
a module in a list. You cannot return one from an `if`. This is what people
mean when they say OCaml has _two_ type systems: the value-level type system,
and a separate module-level type system on top.

There is an extension called _first-class modules_ that does let you package a
module as a value (`(module M : T)`) and unpack it on the other end (`(val v : T`).
It is occasionally useful, but not for everyday code.

The "function-like" thing that takes a module and returns a module is called a
_functor_.
