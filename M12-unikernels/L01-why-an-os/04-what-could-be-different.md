What "could be different" looks like
====================================

Do we _have_ to ship all of that infrastructure, every time, for every 
application? When you deploy a static HTTPS server that handles HTTP, TLS, and
a single network card, does it really need 60 percent of Linux's 30 million
lines of driver code that it will never invoke? Does it need a filesystem layer
if it never touches a disk? Does it need a multi-process scheduler if there is
only one process? Does it need a keyboard driver on a server that has no 
keyboard?

The answer, intuitively, is no. The answer in _practice_, today, is yes, because
that is how monolithic OSes are sold and deployed: as one indivisible blob that
you take or leave. The rest of this module is about how to build a different 
kind of system, where each application ships only the OS code it actually needs,
and where the language itself enforces safety at the layers that used to be C.

We will get there with three ingredients:
- __The library OS:__ break the kernel into libraries. No ambient kernel; the
  application links the parts of the kernel it actually uses.
- __Virtualisation:__ use the hypervisor to provide the protection boundary that
  a library OS cannot.
- __The language:__ use memory-safe OCaml at the OS layer so the TCB stops being
  the world's biggest pile of C.

The synthesis is MirageOS.