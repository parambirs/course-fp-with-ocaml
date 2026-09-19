Common pitfalls
===============

__1. The reference is wrong too__
Two defences. _Keep the reference trivial_: the whole point is that it is so
simple that any reader can convince themselves it is right; if the reference is
more complex than 30-50 lines, you have lost the property. And _check the 
reference against the actual specification once_, by hand or with a few unit
tests, before using it as the oracle.

__2. Incomplete observations__
Comparing only `Dequeue` results misses bugs where the internal state has gone
wrong but the divergence has not yet reached the front of the queue. At minimum,
compare the size after every operation; ideally, compare the full visible state.

__3. Distribution that misses interesting cases__
The canonical mistake in a _keyed_ structure: use the default `QCheck.int` for
keys. The test passes vacuously because no two random commands ever operate on
the same key. Force collisions with a small key range.

__4. Not enough commands__
A bug that only fires after several drain-and-refill cycles (or, for a growing
structure, several resizes) needs sequences long enough to trigger them. Bound
sequences at 30-50 commands by default; experiment with longer for data
structures that grow.

__5. Assuming determinism__
If your data structure has any randomised behaviour (e.g., a hash with 
`Random.int` salt, or any concurrency), the equality check breaks. Either seed
the randomness explicitly so the test is reproducible, or compare equivalence
classes rather than raw observations.
