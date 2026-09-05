Many problems are naturally described by _infinite_ sequences: the primes, the
Fibonacci numbers, the input lines from a socket, the moves available from every
position in a game tree. We do not want all of them at once (we cannot fit them
in memory); we just want the first few, on demand.

OCaml is a strict language. `let xs = 1 :: heavy_computation ()` runs
`heavy_computation ()` immediately, even if we never look at the tail. To
represent something infinite we need to _delay_ evaluation of tail until somebody
asks.
