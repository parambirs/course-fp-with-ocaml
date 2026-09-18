Property-based testing with QCheck
==================================

There is a fundamental limit to unit testing: _you can only check the cases you
thought of_. A bug that only fires on an input you did not consider sits quietly
in the code, passing your test suite, until a user finds it.

Property-based testing closes that gap. Instead of writing down a list (input, 
expected output) pairs, you write down a _property_: a relationship between 
inputs and outputs that should hold _for any_ input. A property-based testing 
library then _generates_ inputs and checks the property on each one. A few 
hundred random inputs exercise corners you would never have written by hand.

The OCaml flavour of this idea is the QCheck library.
