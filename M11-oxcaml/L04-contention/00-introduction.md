Contention: synchronisation at compile time
===========================================

Vanilla OCaml 5 gives you domains (real OS-thread parallelism) but no compile-
time help with the races those domains can create. The runtime conventions are
familiar from any other parallel language: do not share a `ref` across domains;
if you must share, wrap it in an `Atomic.t`; remember to lock; remember to unlock
on the error path. Forget any of these and you have a race that may only fire
under load in productioin.

OxCaml closes the gap with two new axes that work as a pair: __contention__ asks
how a shared value may be _accessed_; __portability__ asks whether a value may
_cross_ to another domain at all.

Recall: what a data race is
---------------------------

Two memory accesses (each a read or a write) _race_ when:
- they target the __same location__,
- at least __one of them is a write__, and
- __no synchronisation__ orders one access before the other: no join, no lock,
  no atomic operation decides which goes first.

What a race _does_ in OCaml: the program stays memory-safe and the damage is
bounded. But bounded behaviour is still surprising behaviour, and still hard to
reason about; the goal now is for races not to happen at all.

Four ingredients of a data race
-------------------------------

1. __Two domains__ executing code in parallel.
2. __A shared memory location__ accessible by both.
3. __At least one write__ (read-read is fine).
4. __Nothing orders the accesses__: no join, no lock, no atomic.

Remove any one ingredient and the race disappears. OxCaml's plan: attack
ingredient 3 with __contention__, ingredient 4 with the synchronised type, the
atomic, and ingredient 2 with __portability__.

