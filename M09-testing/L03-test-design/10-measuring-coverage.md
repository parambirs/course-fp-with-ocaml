Measuring coverage: `bisect_ppx`
================================

Glass-box design promises "a test for every path", but on a real codebase, who
keeps score? You cannot eyeball a twenty-module project and know which 
expressions your suite never ran. _Code coverage_ is the measurement that 
answers the question, and the OCaml tool that performs it is `bisect_ppx`. It
works in three moves:
1. __instrumenets__ your code at build time (inserting a counter at every
   expression)
2. __records__ which of those counters fired while the tests ran,
3. __reports__ each expression as green (ran) or red (never ran). The red is the
   part of your code that no test exercised.

A red expression is a question: _what input would reach it?_ Answering that, in
a cycle, is the coverage loop.

The coverage loop
-----------------

1. Run the suite instrumented.
2. Open the report; find __red__ (unexecuted) code.
3. Ask: "what input reaches this expression?"
    - That question _is_ glass-box design.
4. Change a test to reach it; `dune` re-runs the changed suite; the report 
   updates.
5. Stop when the remaining red is a decision, not an accident.

For a full green-and-red view, `bisect-ppx-report html` renders the report: 
your source with each expression coloured green ("ran under the suite") or red 
("never ran"). On your own machine, `open _coverage/index.html` opens the report 
in the browser.

Coverage is a __signal__, not a goal: 100% green proves every expression ran, 
not that any answer was right. Teams do fall into this trap of 100% coverage. 
Coverage measures _execution_, not _checking_: a suite that calls every function
and asserts nothing is 100% green. Chase regions and boundaries; let the 
percentage follow.
