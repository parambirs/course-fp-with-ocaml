What MirageOS is
================

__MirageOS is a library OS plus a compiler that builds specialised images.__ The
images it produces are called _unikernels_: a unikernel is a single statically-
linked binary that contains both an application and the operating-system pieces
it needs (network stack, storage, scheduling, crypto), bundled together so there
is no separate kernel underneath. The "uni" in _unikernel_ is the single image:
one binary, one address space, one OS-and-application combined unit.

The compiler part is the interesting addition to the library OS part: MirageOS
has its own build tool, `mirage` that takes a high-level description of the
unikernel you want and orchestrates the OCaml compiler, the package manager,
and `dune` into producing the final ELF binary.

A few properties of the resulting image:
- It is a __statically-compiled ELF binary.__ No shared libraries. No dynamic
  loader. Everything the unikernel needs is in the binary.
- It is typically __a few megabytes:__ the mirage.io HTTPS web server is about
  10 MiB total.
- It __boots in milliseconds__ when started under Solo5 on KVM.
- It uses __a few megabytes of RAM__ for minimal workloads.
- It runs as __a VM__ in production (Solo5-hvt on KVM, Solo5-xen on Xen, 
  Solo5-spt as a seccomp-sandboxed Linux process) and can also run as a __plain
  Unix process__ for debugging.

That millisecond boot time enables a different deployment model. An early 
MirageOS research system, Jitsu (_Just-In-Time Summoning of Unikernels_), booted
a unikernel on demand in response to an incoming network request, fast enough
that the image could be started when the request arrived and torn down afterwards.
It is the unikernel version of serverless cold-start, except the cold start is
tens of milliseconds rather than seconds.

Drawn as a layer diagram: the host has hardware at the bottom, a hypervisor 
above it, and several side-by-side unikernels on top. Each unikernel is one tall
column: at the very bottom of the column is the Mirage Runtime (the bits of OCaml
runtime plus the Solo5 host interface). Above that is the application code. 
