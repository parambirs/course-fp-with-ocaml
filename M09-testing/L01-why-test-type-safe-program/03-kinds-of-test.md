Kinds of test
=============

Before any test can do useful work, two questions have to be answered that no
tool answers for you:
- What counts as _correct_ (that is the job of a _specification_)
- _Which_ inputs are worth trying

**Unit tests** are the workhorse. You pick specific inputs and write down the
expected output. `sort [3; 1; 2]` should equal `[1; 2; 3]`. `sort []` should
equal `[]`. Run the function on each, compare the output, report mismatches.
The OCaml library for this in this course is OUnit2. Other libraries (e.g. 
Alcotest) take the same shape with different cosmetics; the conceptual content
is the same.

**Property-based tests**, or PBT. Instead of writing down one input and its
answer, you write down a _property_ that should hold for _any_ input, plus a way
to generate random inputs of the right shape. The library runs the property on
a few hundred inputs and reports any input for which the property failed. The
library we'll use is QCheck, which is the OCaml descendant of Haskell's QuickCheck.
PBT is _particularly_ natural in OCaml: pure functions and equational reasoning
give you a clean way to state properties.

**Expect tests** are a side door. They are useful when the "right output" is too
messy or too varied to write a manual assertion: you let the test runner _capture_
the output the first time, you look at it once, and from then on the test fails
if the output differs from the captured version. They are excellent for 
exploratory work and for end-to-end scenarios.

What about formal verification?
-------------------------------

If types are not enough, why not go all the way and _prove_ the program correct?
Tools like Rocq (formerly Coq), Lean, and Isabelle can in principle express,
mechanically check, and force you to discharge a proof that `sort` permutes its
input and produces a sorted list. So why bother with tests once we have that?

Two reasons.

First, formal verification is _expensive_. Verifying even a modest piece of 
software is a research-grade undertaking, typically requiring multiple times
the original engineering effort. The verified compilers (CompCert), kernels
(seL4), and crypto libraries (Fiat) that exist are real engineering triumphs;
each took person-years. For a typical application or library, a proof is overkill.

Second, the _specification problem_ does not go away. To prove `sort` correct,
you have to write down what "correct" means, in the proof assistant's language,
with full formality. That specification might itself contain bugs. Tests express
the same property at less formality, are vastly cheaper to write, and on a 
well-chosen sample tell you most of what a proof would tell you.
