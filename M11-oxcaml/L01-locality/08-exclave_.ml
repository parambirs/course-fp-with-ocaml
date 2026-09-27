type point = { x : float; y : float }

(* 
Returning a local value: `exclave_`
-----------------------------------

Sometimes you _do_ want a helper function whose job is to build a fresh local
value for the caller. The standard example: a function `midpoint a b` that
allocates a fresh point between two input points and returns it. Where should
the fresh point live?

Not on `midpoint`'s own stack frame: that frame is about to disappear when
`midpoint` returns. The right place is the **caller's** region: the caller is
one whose lifetime the new point will share.

The `exclave_` keyword expresses exactly that. (The name comes from the 
geographic sense of "exclave": a piece of one country's territory that sits
inside another's. An `exclave_` allocation sits in the _caller's_ region while
syntactically appearing in _this_ function's body.)
*)
let midpoint (a @ local) (b @ local) : point @ local =
  exclave_ { x = (a.x +. b.x) /. 2.0;
             y = (a.y +. b.y) /. 2.0 }

(* 
The body uses `exclave_` to allocate the record in the caller's region rather
than the helper's region. So the new point is local from the caller's point of
view, lives as long as the caller's region, and disappears when the caller's
frame goes.

Drop the `exclave_` and the function still compiles: the `point @ local` return
annotation is satisfied because a `global` value coerces freely to local. But
now the record is heap-allocated and merely coerced, not placed in the caller's
region: exactly the allocation `exclave_` exists to remove. 
*)

(* 
Composition works:
*)
let translate (p @ local) (dx : float) (dy : float) : point @ local =
  exclave_ {x = p.x +. dx; y = p.y +. dy }

(* 
A chain of `exclave_`-using helpers passes the buck up: each helper allocates
in its caller's region. The chain bottoms out at the original non-exclave-using
caller, whose region is where every intermediate value ends up.
*)

(* 
A subtle restriction: `stack_` only works on a _syntactic_ allocation site (a
record literal, a tuple, a closure, a boxed number). Write `stack_ (midpoint a b)`
and the compiler answers "This expression is not an allocation site": 
`midpoint a b` is a function call, not an allocation. The function's job, if it
wants to return something stack-friendly, is to use `exclave_`.
*)
