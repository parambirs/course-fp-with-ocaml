Mode crossing for primitive types
=================================

```ocaml
let distance (a @ local) (b @ local) : float =
  let dx = a.x -. b.x in
  let dy = a.y -. b.y in
  Float.sqrt (dx *. dx +. dy *. dy)
```

Look back at `distance`: it takes two `local` points and returns a `float`, with
no `exclave_` and no `@ local` on the return type. How does the `float` get out?

The answer is __mode crossing__. Some types carry no evidence for a particular
mode axis: there is no aliasing risk, no escape risk, nothing the mode is 
tracking. For such types the compiler lets a value silently change mode along
that axis. On the locality axis:
- `int`: lives in a register, no heap baggage. A `local` int can always be used
  where `global` is expected. `int` _mode-crosses_ locality.
- `bool`: same story.
- `float` (the _boxed_ default): _does not_ mode-cross locality in vanilla
  OxCaml, because a boxed `float` is a heap-allocated block.

So how does `distance` return a `float`? It does not return a _local_ float:
`Float.sqrt` allocates a fresh boxed float on the heap, so the value flowing
out is global from the start, not a local that got mode-crossed away.

For `int`-style primitives the cross is silent:

```ocaml
let bump (x @ local) : int = x + 1
(*=> val bump : int @ local -> int = <fun> *)
```

Local input, global output: the compiler accepts the coercion because `int` is
its own evidence: it lives in a register, it cannot dangle. 

Annotating `distance`'s return as `float @ local` would _compile_ and change
nothing, because a `global` float coerces down to `local` for free; the float's
real cost is the heap _allocation_, not escape.

Mode crossing: free coercion for register-sized types
-----------------------------------------------------

Type                    Mode-crosses locality?
----                    ----------------------
int, bool, char         Yes (one register)
float# (unboxed)        Yes
float (boxed default)   No
Records, tuples, lists  No

An `int @ local` can be silently used where `int @ global` is expected. A 
`point @ local` cannot.
