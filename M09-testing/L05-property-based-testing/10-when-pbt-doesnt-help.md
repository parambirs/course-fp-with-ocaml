When PBT does not help
======================

There are cases where unit tests still win.

__Specific known cases.__ "What does `sort [3; 1; 2]` return?" is a unit test,
  not a property. PBT cannot tell you the _answer_ to that specific question.

__Where the spec IS a list of cases.__ Some functions are defined by a finite
  table (the days of the week, the bytecode opcodes). There is no "for all"
  structure to abstract over; a hand-written case per row is more honest.

__Cases where generators are expensive.__ If generating a valid input is itself
  a multi-step process (parse, normalise, validate), a hand-written corpus of
  representative inputs may be cheaper than a custom generator.

__Cases where the property is just "the output equals the expected output."__
  That is just unit testing.

The right reflex is: unit tests for _known specific cases; PBT for invariants._
They are complementary, just like types and tests.
