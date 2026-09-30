Ruling out data races: the two-step argument
============================================

Consider the scenario the previous lecture warned about:

    Domain 1                    Domain 2
    --------                    --------
    t.mood <- Happy             t.mood <- Sad      <- DATA RACE

The mode system prevents this with a two-step argument:
1. __Portability__ ensures that any closure crossing a domain boundary is
  `portable`, which means it treats its captured values as `contended`.
2. __Contention__ ensures that `contended` values cannot have their mutable
  fields read or written.

Step 1 guards the only door a value has into another domain; step 2 disarms
whatever walks through it. Together, the two rules make data-race freedom a
compile-time guarantee: there is no way to assemble the racy picture above out
of typechecked parts.
