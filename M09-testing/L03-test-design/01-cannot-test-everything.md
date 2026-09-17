Designing test cases: black-box and glass-box
=============================================

The specification for a function tells you _what_ to check. It does not tell you 
_on which inputs_. The input space of even a toy function is so large that for 
any test suite, "which inputs" to test with is the most important question. A 
test suite is a sample of inputs; and we need to sample well.

_Black-box testing_ chooses inputs by reading the specification and deliberately 
ignoring the implementation: the code is a black box with only its contract 
visible. _Glass-box testing_ chooses inputs by reading the implementation: the 
box is transparent, and we aim tests at every path through the code. The 
techniques complement each other.

You cannot test everything
--------------------------

Take the `Rational` module from the previous lecture. Its `add` takes two 
rationals; each rational was made from two `int`s; and OCaml `int` has 63 bits.
So the input space of `add` has (2^63)^4 = 2^252 points. Checking one addition
per nanosecond, a complete sweep takes about 10^59 years. The universe is about
10^10 years old. Exhaustive testing is not "expensive"; it is not happening.

So every test suite, no matter how diligent, samples a vanishingly small fraction
of the input space. The question that separates a good suite from a wasteful one:
_do your samples tell you anything new?_ A thousand similar inputs (e.g. for 
`add`, `(1, 2)`, `(3, 4)`, `(1, 3)` and `(5, 6)`) are a thousand copies of one
test. 

The craft: pick inputs that each tell you something __new__.

Partition the input space
-------------------------

Input spaces are not uniform. They divide into regions in which the code behaves
_the same way_ for every point in the region. Within a region, one sample is as
good as a million; the information is in visiting _every region_, not in 
revisiting one.

The regions come from two places, and the two sources give the two techniques
their names. 

The _specification_ draws boundaries: a requires clause splits "in bounds" from 
"out of bounds", a raises clause splits "normal" from "exceptional", phrases like 
"the first occurrence" split "occurs once" from "occurs many times" from "does 
not occur". Reading region boundaries off the spec is black-box design. 

The _implementation_ also draws boundaries: every `if` and every `match` splits
the inputs that go one way from the inputs that go the other. Reading those
boundaries off the code is glass-box design.

When your chosen inputs collectively visit all the interesting regions, your
suite has good _coverage_ of the space. 
