Data races are undefined behaviour
==================================

_Data races_ are bugs that appear when a program runs on more than one core at
once. To use the cores a modern machine has, the program must do several things
_at the same time_. What happens when two cores touch the same memory?
- in C/C++: undefined behaviour
- in OCaml: weaker than sequential, but still memory-safe
