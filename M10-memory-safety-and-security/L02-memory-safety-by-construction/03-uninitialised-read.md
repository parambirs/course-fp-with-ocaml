Uninitialised read: ruled out by binding-time initialisation
============================================================

The C uninitialised-read pattern was: a program declares a variable, reads it
before assigning, and gets whatever bytes were left over. In the kernel cases,
the leftover bytes were sometimes sensitive, and the bug became a security
incident.

OCaml rules this class out by _requiring an initial value at binding time_. 
There is no equivalent of `int x;`. Every `let x = ...` requires the right-hand
side to evaluate to a value. For mutable storage the same rule applies: `ref`
requires an initial contents, and `Array.make n x` requires the fill value `x`.
There is no `Array.uninitialised n` in the safe library.

The closest analogue is `ref None`, which holds the well-typed value 
`None: 'a option`; reading it returns `None`, which the type system forces the
programmer to handle. There is no path from `ref None` to leaking a secret.

```ocaml
let x = 42    (* a value is required *)
let r = ref None  (* even "empty" is the value None *)
```
