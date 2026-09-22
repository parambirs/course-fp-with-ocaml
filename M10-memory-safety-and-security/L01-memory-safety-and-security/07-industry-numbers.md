So what? The industry numbers
=============================

The reason the industry treats memory bugs as a strategic risk is the scale at
which they occur, and what an attacker can do with one.

Around 2019, several large vendors independently published the same number from
their own internal data. Microsoft's Security Response Center reported that
_roughly 70 percent of the high-severity bugs Microsoft assigned a CVE to were
memory-safety issues_, with twelve years of data and the proportion flat, 
despite hundreds of millions of dollars spent on C tooling. Chromium reported
the same 70 percent. 

__Share of severe bugs that are memory-safety bugs:__

Microsoft (2019)        XXXXXXX___ (70%)
Chrome (2020)           XXXXXXX___ (70%)
Android critical (2022) XXXXXXXXX_ (86%)
0-days in wild (2021)   XXXXXXX___ (67%)

Same team, two languages
------------------------

The cleanest evidence is Google's Android team. Android ships a large layer of
_managed_ code (Java, Kotlin) over a lower layer of _native_ code (C and C++),
and from 2019 the team began moving new code to memory-safe languages, with Rust
entering the native layer. Their report _Memory Safe Languages in Android 13_
shows that memory-safety bugs dropped from 76 _percent of Android's vulnerabilities
in 2019 to 35 percent in 2022_, tracking the fall in new C and C++ code, and
the team had found _zero_ memory-safety vulnerabilities in Android's Rust code.

Same product, same team, same release process. The variable that explains the
difference is the language, not the discipline. 

The bugs that remain are still the worst ones: in 2022, memory-safety issues
were a minority of Android's bugs but _86 percent of its critical-severity
vulnerabilities_.

Another data point comes from Google's Project Zero, which tracks zero-day
exploits detected in actual use. Its review of 2021 found that 39 of the 58
in-the-wild 0-days that year, _about 67 percent_, were memory-corruption
bugs. These are the bugs attackers actually chose to invest in. They keep
choosing memory-safety bugs because they keep working.

From a memory bug to arbitrary code execution
=============================================

A memory bug is rarely just a crash. With modest attacker effort it becomes
_arbitrary code execution_: the attacker gets your program to run code of their
choosing, with your program's privileges. Once that happens, every other security
boundary is bypassed.

The chain has a stable five-step shape, using a use-after-free as the example:

A `free` leaves a dangling pointer (the bug). The attacker _heap-sprays_, forcing
many allocations whose bytes they control, so the freed slot refills with their
data. The program's next access through the dangling pointer reads those bytes
as the original type (_type confusion_), typically following an attacker-chosen
function pointer. To run on a system that marks data non-executable, the attacker
uses _return-oriented programming_: a chain of addresses into existing code
fragments, each ending in `ret`, assembled into the computation they want. The
final _payload_ runs.

  1. Free (dangling pointer left) -->
  2. Heap spray (refill the slot with attacker bytes) -->
  3. Type confusion (old pointer reads the new bytes) -->
  4. ROP (chain existing code fragments) -->
  5. Payload (attacker code runs)

Mitigations exist (address randomisation, non-executable data, stack canaries,
control-flow integrity) and each makes this harder, but none closes the class.
After three decades of layered mitigations, Microsoft's 70 percent line has not
moved.

