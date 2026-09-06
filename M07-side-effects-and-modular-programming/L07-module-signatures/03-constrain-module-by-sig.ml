module type COUNTER = sig
  val next : unit -> int
  val reset : unit -> unit
end

(* 
To attach a signature to a module, write the signature after a colon in the 
module definition:
*)
module Counter : COUNTER = struct
  let n = ref 0
  let next () = 
    incr n;
    !n
  let reset () = n := 0
end
(*=> module Counter : COUNTER *)

let _ = Counter.next()  (* = 1 *)
let _ = Counter.next()  (* = 2 *)
let () = Counter.reset ()
let _ = Counter.next()  (* = 1 *)

(* 
Two things are happening at the colon. 
First, the compiler _checks_ that every value listed in `COUNTER` is provided
by the structure, with a type matching or more general than what the signature
requires.
Second, the compiler _hides_ anything not in the signature. The internal `n` is
not listed, so from the outside, `Counter.n` does not exist.
*)
let _ = !Counter.n
(*=> Error: Unbound value Counter.n *)

(* 
Terminology: the signature *seals* the module. Anything not listed is irrevocably
hidden from anyone holding the sealed module.

If you want both a sealed and an unsealed view, you can define two names:

    module CounterFull = struct ... end
    module Counter : COUNTER = CounterFull

`CounterFull` exposes everything, `Counter` exposes only what `COUNTER` allows.
Most code never needs this; you usually want the sealed view.
*)

(* 
Why hide internals?

Two reasons, and they are the two reasons every encapsulation mechanism in
every programming language exists.

1. Invariants
Suppose you designed `Counter` to count up from zero, monotonically, never going
backwards. With the internal `ref` exposed, any caller can break that invariant
by writing `Counter.n := -100`. The signature makes the invariant _enforceable_:
external code can only interact with the counter through `next` and `reset`.

2. Change
Suppose six months from now you decide the counter should be an atomic counter
for multi-threaded use, or that it should persist its value to the database, or
that it should use Zarith to handle arbitrary-precision values. None of those
changes affect the _interface_. With the signature in place, you can change the
implementation freely and no caller breaks. Without the signature, callers may
have come to rely on the internal `ref`, and your refactor breaks their code.

The first reason is _encapsulation_ (hiding for safety); the second is 
_abstraction_ (hiding for flexibility). Real signatures do both at once, and
both are why the OCaml standard library exposes types through their operations
rather than as raw records.
*)
