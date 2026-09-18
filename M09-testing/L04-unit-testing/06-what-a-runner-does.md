What a runner does, and does not do
===================================

OUnit2 (and its peers) runs named cases and report failures. That is the whole
job. 

Three things it deliberately does __not__ do, each handled elsewhere:
- __Generate inputs__: Every case is one hand-picked input. Random exploration
  of the input space is property-based-testing.
- __Measure coverage__: "Did my cases reach every branch?" is the coverage
  question, answered by libraries like `bisect_ppx`.
- __Pick the cases for you__: _Which_ inputs to test is test design; the runner
  just runs whatever you wrote.

One sibling of the unit test is worth naming: the _expect test_. Instead of
writing the expected value by hand, you run the case once, let the framework
capture the actual output, read it, and keep the captured version; from then on,
the case fails whenever the output changes. It is a unit test whose expected
side is recorded rather than written, and it is most useful where the output is
messy or evolving (pretty-printers, error reports, end-to-end transcripts).
Real World OCaml's testing chapter shows the workflow with `ppx_expect`.