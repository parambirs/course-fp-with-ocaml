OCaml5 runs in parallel: domains
================================

A _domain_ is a unit of parallel execution that runs on its own core. 
`Domain.spawn f` starts a new domain running the function `f`, and `Domain.join`
waits for it to finish and collects its result. See `031-domains.png`.

A racy OCaml counter
--------------------

The same shape as the C program, in OCaml: a shared `int ref`, two domains each
incrementing it a million times, no synchronisation.

```ocaml
let counter = ref 0

let bump () =
  for _ = 1 to 1_000_000 do
    incr counter
  done

let () =
  let d1 = Domain.spawn bump in
  let d2 = Domain.spawn bump in
  Domain.join d1; Domain.join d2;
  Printf.printf "expected 2000000, got %d\n" !counter
```

Run on a multi-core machine:
```
> ocaml 032-counter-race.ml 
expected 2000000, got 1019277

> ocaml 032-counter-race.ml
expected 2000000, got 1079876
```

- Same lost updates as the C version: `incr counter` is read, add, write, and 
  the two domains interleave.
- But _no segfault, no heap corruption, no OS-secret leak_. 
- A wrong-but-bounded integer, not undefined behaviour.

OCaml's position: defined, and bounded
--------------------------------------

In OCaml's memory model, the locations are the mutable ones: ref cells, array
elements, mutable record fields. The synchronisation that orders accesses comes
from the operations built for the purpose: `Domain.spawn` orders everything
before the spawn ahead of the new domain's first step; `Domain.join` orders the
joined domain's last step ahead of everything after the join; locking a `Mutex`
and operations on an `Atomic.t` cell create order the same way. Two accesses
to the same mutable location, at least one a write, ordered by none of these:
a data race, the same three conditions as in C.

The first half of OCaml's answer is summarised by the initials DRF-SC. The SC is
_sequential consistency_: a program is sequentially consistent when it behaves
exactly as if all the steps of all its domains were interleaved into a single
global order. That is the single-threaded intuition you already have, lifted to
many cores; it is the behaviour you would _want_. _DRF-FC_ is then the guarantee
that _data-race-free programs are sequentially consistent_: if your program has
no data races, you get that global-order behaviour and need not think about
reorderings at all. C and C++ promise this much too.

The second half is where the languages part. If your program _does_ have a race,
OCaml still makes a promise that C and C++ refuse to make: the behaviour is
_weakly defined but bounded_, and the program stays __memory safe__. A racy read
of an `int` returns some value that was actually written to that location at 
some point, not a random bit pattern. A racy read of a boxed value (a record or
array) may observe an earlier or a partially updated state, but never a wild
pointer into unmapped memory. 

In OCaml, data races are _bounded in space and time_. Bounded in space: a race
on one location cannot affect any other location. Bounded in time: a race cannot
reach into the race-free stretches of the run before or after it. Together, every
data-race-free _part_ of the program keeps its sequential meaning, even while
some other part is racing; the property is called _local DRF_ (local data-race
freedom). One concrete consequence: if a domain reads the same ref twice and
nothing writes that ref concurrently, the two reads agree, whatever races are
raging elsewhere in the program. In C/C++, a race on an _unrelated_ variable can
break this. Java's memory model, for comparison, bounds races in space but not 
in time. And the stronger promise is cheap: the sequential cost of providing it 
is zero on x86 and under a percent on ARM.

C UB vs OCaml bounded
---------------------

                                C / C++                   OCaml 5
Race-free program               sequentially consistent   sequentially consistent
Racy program                    **undefined behaviour**   weakly defined but **bounded**
Can a race segfault or leak OS  yes                       no 
memory?  
Can a race on `x` corrupt `y`?  yes                       no: bounded in **space**
Can a race corrupt the race-    yes                       no: bounded in **time**
free rest of the run?

