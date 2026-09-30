(* 
The same contended mode that rejected t.mood: the atomic passes, for the write
and read alike.
*)

let bump (a : int Atomic.t @ contended) = Atomic.incr a
let peek (a : int Atomic.t @ contended) = Atomic.get a

(* 
`Atomic.t` _mode-crosses contention_.
  - the compiler accepts read and write at any contention mode.

The runtime serialises atomic operations.
*)