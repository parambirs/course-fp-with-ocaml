The fix: synchronisation
========================

The cure for a data race is the same in every language: knock out the third
condition of the definition. Introduce synchronisation that orders one access
before the other, and the pair no longer races. 

For a single shared counter or flag, use `Atomic`. An `Atomic.t` wraps a value
so that `Atomic.incr`, `Atomic.get`, and friends are indivisible: no other
domain can interleave inside one of them. Swapping `ref/incr` for `Atomic.make`/
`Atomic.incr` removes the race:

```ocaml
let counter = Atomic.make 0

let bump () =
  for _ = 1 to 1_000_000 do
    Atomic.incr counter
  done

let () =
  let d1 = Domain.spawn bump in
  let d2 = Domain.spawn bump in
  Domain.join d1; Domain.join d2;
  Printf.printf "expected 2000000, got %d\n" (Atomic.get counter)
```

Now each increment is one indivisible operation. Another operation may run before
or after it, but cannot slip a read or write into its middle. Running the program
therefore prints the same total every time:

```
> ocaml 041-atomic-counter-race.ml
expected 2000000, got 2000000

> ocaml 041-atomic-counter-race.ml
expected 2000000, got 2000000
```

For anything more than a single word (updating two fields together, a list, a
hash table), wrap the shared state in a `Mutex`: take the lock, do the update,
release the lock, so only one domain is inside the critical section at a time.

`Atomic` for one cell, `Mutex` for compound state, is the whole rule of thumb.
