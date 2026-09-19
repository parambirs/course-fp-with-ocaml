Limits and extensions
=====================

__Limit 1: non-determinism__
If the implementation is non-deterministic (e.g. concurrent code, hash-table
iteration order), the simple equality check `or_ = oref` fails because the
observations _legitimately_ differ. The fix is to compare _equivalence classes_:
maps as their multi-sorted contents, iteration as the sorted result of `to_list`.

__Limit 2: concurrent code__
For multi-threaded data structures, you want to test linearisability: the parallel
history is _equivalent to some sequential interleaving_. This is what the
multicoretests library does for OCaml 5's parallel runtime, with `qcheck-stm`
(stateful model) and `qcheck-lin` (linearisability). The underlying technique is
the same: define commands, run on a model, check equivalence.

__Limit 3: external state__
If the data structure interacts with the filesystem, network, or database, the
reference can sometimes be an in-memory mock. When the external state itself is
the spec, model-based testing degrades to integration testing.

__Extension: state-aware command generation__
A more advanced technique is to make the _generator itself_ aware of state. For
example, after an `Add 5`, the generator should be biased to generate `Find 5`
or `Remove 5` (to exercise interesting follow-ups), not just uniform random
keys. Libraries like `qcheck-stm` support this via a "command precondition"
mechanism: each command can be conditioned on the current model state.
