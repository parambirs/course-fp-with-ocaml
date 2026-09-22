What "undefined" means
======================

The C standard distinguishes three related but importantly different kinds of
"this is not quite specified":

1. Unspecified behaviour.
The standard lists several possible behaviours and lets the implementation pick
one, without requiring documentation. Example: the order of evaluation of
subexpressions inside `f(g(), h())` is unspecified; the compiler may call `g`
before `h` or `h` before `g`, and either is legal.

2. Implementation-defined behaviour.
The implementation must pick a behaviour from a documented set, and document its
choice. Example: `sizeof(int)`, or whether right-shift of a negative integer is
arithmetic or logical, is implementation-defined.

3. Undefined behaviour.
The standard places _no_ requirement on what the program does. The program is
said to have no defined meaning at all. E.g. null dereference, signed overflow,
use-after-free.

The first two are awkward but manageable: a portable C program avoids relying on
unspecified order, and consults the implementation manual where it must depend
on implementation-defined choices. The third, undefined behaviour, is the 
dangerous one and the real problem.

The reason undefined behaviour is qualitatively different is that the compiler
is allowed to _assume_ it does not happen. The compiler _propagates_ this 
assumption backwards through its optimisation passes, frequently in ways the
programmer did not anticipate.

In practice, the compiler optimises code on the _assumption_ that UB never 
occurs, and the resulting program then does something the programmer did not
intend. From the perspective of someone debugging the failure, it looks like the
compiler "misbehaving".

A concrete UB-driven miscompile
-------------------------------

Consider this C function, simplified from a real Linux kernel patch:

```C
struct sock *tun = ...;
struct sock *sk = tun->sk;    // dereferences tun
if (!tun) return POLLERR;     // dead code per the compiler
return POLLIN;
```

What the _C programmer_ sees: read `tun->sk` into `sk`, then check whether `tun`
is null; if it is null, return an error, otherwise return the OK code. 

What the _compiler_ sees: On line 2 the code dereferences `tun` (to read 
`tun->sk`). Dereferencing a null pointer is undefined behaviour. The compiler
concludes that, since the program is well-defined, `tun` _cannot have been null_
at line 2. Working backwards, by line 3 `tun` is _known to be non-null_. 
Therefore the test `if (!tun)` is dead code: it can never be true. The compiler
removes the check.

The defensive null check is silently deleted. The bug appears later, when an
attacker arranges for `tun` to actually be null. This was CVE-2009-1897, a real
Linux kernel vulnerability. The bug is _not_ a compiler bug: the C standard 
makes this legal. The bug is the source code's reliance on UB, a check written
_after_ the dereference that the standard reads as a promise the check is 
unnecessary.

The smaller version of the same effect is an overflow check. Signed-integer
overflow is also undefined, so the compiler may assume `x + 100` never wraps
below `x`, and delete a guard written that way. See `deleted_check.c`.

Why compilers cling to UB
-------------------------

If undefined behaviour is dangerous, why does the C standard have it at all?

1. _Performance:_ C was designed to be a thin layer over the hardware. Many CPU
  operations behave differently on different platforms: integer overflow wraps
  on x86 but traps on some embedded chips; unaligned loads are fast on x86 but
  illegal on older ARM. If the standard demanded one specific behaviour 
  everywhere, the compiler would have to insert checks, or emulate the "wrong"
  behaviour, on every platform where the hardware disagreed. By calling these
  cases _undefined_, the standard tells the compiler "do whatever the hardware
  does, insert no checks."

2. _Optimisation:_ Dead-code elimination, loop unrolling, and pointer-aliasing
  assumptions all rely on knowing what the program is and is not allowed to do.
  UB carves out the cases the optimiser can assume away. A compiler that took
  every "could this be UB?" question at face value would generate much slower
  code.

C earned its place partly because it runs nearly as fast as hand-written 
assembly. The price is that the language gives you many ways to write code with
no defined meaning, and the compiler will silently optimise on the assumption
that you did not.

