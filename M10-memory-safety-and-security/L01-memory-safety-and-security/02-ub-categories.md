The categories of UB that matter
================================

The C standard lists hundreds of specific UB cases. They cluster into four
broad categories:

1. __Memory__. Reading or writing memory the program does not own. This is the
  category that becomes most of the world's CVEs.
2. __Integer and arithmetic__. Signed-integer overflows, division by zero, 
  shifts by negative or oversized amounts.
3. __Aliasing and concurrency__. Reading a value through a pointer of the wrong
  type, and data races (two threads touching the same memory without 
  synchronisation).
4. __Lifetime__. Using a pointer after the memory it points to has been freed,
  or after a stack frame has been destroyed.

We'll focus mainly on the first and the fourth.

The four canonical memory bugs
==============================

Within the memory-and-lifetime cluster, four named bugs come up again and again
in real systems. They split cleanly along two axes: is the access in the wrong
_place_ (spatial) or at the wrong _time_ (temporal)?

Wrong PLACE (spatial)   Wrong TIME (temporal)
---------------------   ---------------------

Buffer overflow         Touch a block
(read/write past an     after it is freed
array's end)            (36% of Chrome bugs)
(Heartbleed (2014))

Uninitialised read      Double-free
(read memory before     (free the same block
it is written)          twice)
(kernel info-leaks)     (corrupts the allocator)

Each is undefined behaviour; each has produced thousands of CVEs.
