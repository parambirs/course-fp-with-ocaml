Common pitfalls
===============

__"UB is a compiler bug":__ It is not. The standard explicitly permits the 
compiler to do anything when UB is triggered. The bug is in the source program.

__"If it works on my machine, it has no UB":__ Many UB-driven bugs are input- or
timing-sensitive, and a line that "works" on one compiler version can miscompile
on the next as the optimiser gets smarter. (E.g. `deleted_check.c` demo.)

__"Memory-safe languages are slow":__ OCaml's native compiler is typically within
a small constant factor of C, and the GC adds a fraction of a percent in most
workloads. The performance argument for C is real but small; the safety argument 
against it is large.

__"Just be careful when writing C":__ Decades of trying, at the cost of hundreds
of millions of dollars, did not move Microsoft's 70 percent. "Be more careful"
is not a working mitigation at scale.

__"Memory safety means secure":__ It does not; it closes one large class, not 
all of them. Log4Shell (CVE-2021-44228), the 2021 remote-code-execution flaw in
Log4j, was not a memory bug at all: a crafted log string triggered a JNDI lookup
that fetched and ran attacker-controlled code, in a fully memory-safe language.
The 70 percent that memory safety removes is the highest-leverage single
intervention, but the other 30 percent, injection, logic errors, misused crypto,
is still yours to get right.
