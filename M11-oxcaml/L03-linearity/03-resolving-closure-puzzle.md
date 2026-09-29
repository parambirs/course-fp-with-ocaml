Resolving the closure puzzle
============================

The rule:

__A closure that captures a `unique` (or `once`) value is itself given mode
`once`.__

The reasoning: each call to the closure uses the captured value once. If the
captured value tolerates at most one use (a unique value being consumed, a once
value being used), then the closure tolerates at most one call. Capture is not
consumption, but it transfers the restriction from the captured value to the
closure.

This is automatic. You do not annotate it; the compiler computes the closure's
mode from the modes of its captures.

```ocaml
let wat () =
  let t = alloc 42 in       
  let f () = free t in      
  f ();
  f () 
```

In `wat`, the closure `f` captured the unique `t`, the compiler marked `f` as
`once`, the first `f ()` consumed that single use, and the second `f ()` was
rejected, not because `t` was already freed (the linearity check fires before 
any value-level reasoning about `t`), but because `f` itself had already been
used.

This is also why the two axes ship together: uniqueness alone cannot police a
unique value that hides inside a closure, linearity is the axis that can.
