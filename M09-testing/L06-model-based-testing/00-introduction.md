Model-based testing of stateful data structures
===============================================

Most of real software is not just _pure_ functions. A queue is _stateful_: what
`dequeue` returns depends on every `enqueue` and `dequeue` that came before it.
A hash table, a file handle, a database all are stateful. The entire OS is
stateful. And the property "for every input, the output is correct" no longer
applies, because there is no single input; there is _history_.

This lecture shows how to extend PBT to stateful code. The technique is _model-
based testing_: write a simple, obviously-correct reference implementation (often
a list or a sorted list); generate random sequences of operations; run each
sequence against both your sophisticated implementation and the reference; 
assert observable equivalence at every step.

If your real implementation is correct, the test passes for any operation 
sequence. If it has a bug, some sequence triggers a divergence between the two
implementations, and QCheck shrinks that sequence to the smallest one that still
diverges. The result is a tiny reproducer for a stateful bug, which is what you
need to debug it.
