Faults and failures
===================

The everyday word _bug_ is fine, but to be precise about what testing does, two
sharper terms help.

A _fault_ is the human error in the code: the wrong operator, the swapped
arguments, the missing base case. Faults exist in the source, often silently,
before they have any visible consequence.

A _failure_ is the observable violation of intended behaviour: the `sort` that
returns `[3; 1; 2]` when it should return `[1; 2; 3]`; the crashed program; the
wrong invoice.

Dijkstra put the limit of testing in one sentence in 1970: "Program testing can
be used to show the presence of bugs, but never to show their absence". A green
suite does not certify the faults are gone; it certifies that on the inputs we
happened to try, no fault produced a visible failure. The value of a test is
bounded by the cleverness of the input behind it.

_Testing_ is the craft of turning faults into failures: driving the program with
inputs chosen so that the errors hiding in the source produce behaviour we can
observe.

_Debugging_ is the reverse traversal: tracking an observed failure back to the
fault that caused it, and fixing that fault.

When a test does turn a fault into a failure, the remaining work is _debugging_.
The advice here is to behave like a scientist. Look at the evidence (the failing
input, the wrong output); form a hypothesis about what the code must be doing to
produce it; design the _smallest_ experiment that would confirm or refute the
hypothesis (usually: a smaller input that still fails); and repeat until the 
fault is cornered. 

The single most useful debugging move is _shrinking the failing input_: a bug
report that says `sort [2; 1] = [2; 1]` points at the fault far better than
one that says a 10,000-element list came back wrong. PBT library performs exactly
this shrinking step, automatically.

_Black-box_ testing: write tests against the specification, ignoring the implementation.

_Glass-box_ testing: write tests that exercise every branch of the implementation.
