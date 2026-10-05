Ingredient 3: the language
==========================

Inside a single unikernel image there is no MMU wall between the application and
the network stack, between the network stack and the TLS library, between the
TLS library and the crypto primitives. The unikernel runs at the guest's highest
privilege level; a wild pointer in the TLS state machine could, in principle,
scribble over the scheduler's run queue or hand an attacker the keys. The
hypervisor cannot help; it does not see inside a guest.

So a _safe_ language has to do the job the MMU used to do. OCaml's GC makes
use-after-free a category error, the type system makes type confusion 
unexpressible, exhaustive matching removes the null-dereference class, and
immutability-by-default shrinks the aliasing surface. 

A small, audited unsafe core
----------------------------

Even a safe language needs an unsafe core: the runtime itself is C, and a few
primitives genuinely have to talk to hardware or run in constant time. For a
MirageOS unikernel the arithmetic is: the OCaml runtime (about 30-40k lines of
C, maintained by the upstream OCaml team), Solo5 (about 5 thousand lines per
backend, maintained by the Solo5 project), and a few hundred lines of machine-
checked crypto C. Call it 40 thousand lines of C, against the 30 million of a
Linux TCB. 

OCaml's GC inside a unikernel
-----------------------------

One language-level design point makes "OCaml as the OS" practical. The OCaml
garbage collector is compacting, incremental, and generational: the minor heap
is a small contiguous bump allocation region, the major heap is swept in
bounded slices, and a single pause stays small. Push that into a unikernel and
three properties travel well:
- __Bounded pauses:__ No stop-the-world rescan of the world in the common case;
  latency-sensitive network services tolerate the GC.
- __No kernel allocator needed:__ A library OS has no `kmalloc` (the kernel's
  internal `malloc`) to lean on. OCaml's GC manages its own heap on top of one
  static memory region that Solo5 hands the image at boot, and that is all it
  needs.
- __Statically linked, dead-code eliminated:__ The GC lives in the unikernel
  image next to the application; link-time dead-code elimination strips what
  the application never uses.

A language with a heavier, less predictable GC would struggle in this regime;
a language with no GC at all pushes manual memory management back into the
application. OCaml's collector is the middle path.




