What locality mode captures
===========================

A value at mode __`local`__ is _scoped_: the compiler guarantees it cannot 
escape the region it was created in. It cannot be returned, stored in a longer-
lived cell, or captured by a closure that outlives the scope. Everything else
(the default) is __`global`__ and may escape freely. Escape is a _type error_.

That same "cannot escape" guarantee has a second, performance payoff. If the 
compiler knows a value never escapes its scope, the value is safe to put on the
__stack__: when the frame is popped, no live references to it can survive. 

Locality also buys performance: stack allocation
------------------------------------------------

OCaml allocates almost everything on the heap. Tuples, records, closures, boxed
floats, list cons cells: each is a fresh allocation, a minor-heap pointer bump
the GC later reclaims. For most code this is fine. In hot loops it bites: a 
renderer that produces millions of intermediate 2-D points per frame pays GC
pressure for values that live a few nanoseconds and should sit on the stack.
Vanilla OCaml cannot oblige, because it does not know whether a given `point`
escapes. Locality supplies that knowledge: a `local` point provably does not
escape, so the compiler can put it on the stack.

Latency-sensitive teams take this seriously enough to change languages over it.
Discord published a much-read account of their "Read States" service: written in
Go, it suffered latency spikes every two minutes, traced to the Go garbage
collector pausing to scan the heap regardless of how little garbage there was.
Their fix was to rewrite it in Rust, which has no GC, and the tail-latency
spikes disappeared. 

OxCaml's locality is the same win without leaving OCaml or its GC: a value the 
compiler proves cannot escape goes on the stack, where the collector never has 
to look at it.

The locality axis
-----------------

Mode              Meaning                 May escape?
----              -------                 -----------
global (default)  Lives on the heap       Yes
local             Confined to its region  No
