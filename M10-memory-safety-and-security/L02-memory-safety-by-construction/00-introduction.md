Framing
=======

The previous lecture catalogued the four canonical memory-safety bugs in C 
(use-after-free, buffer overflow, uninitialised read, double-free) and why they
dominate real-world CVEs. In this lecture, for each of the four bugs, we 
identify _which_ language feature rules it out, _where_ in the runtime the rule
is enforced, and _what_ the cost is. 

Then we sketch the runtime infrastructure that makes these rules implementable: 
tagged pointers, block headers, and what the garbage collector actually does.
