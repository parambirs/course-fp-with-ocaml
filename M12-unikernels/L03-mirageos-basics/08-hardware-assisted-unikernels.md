Advanced topic: hardware-assisted unikernels
============================================

A unikernel is not pure OCaml. The image links the OCaml runtime, which is C,
plus any C stubs the application reaches through the foreign-function interface.
As the memory-safety module argued, OCaml's guarantees stop exactly at that
boundary: a bug in the C is unconstrained, and inside a unikernel there is a 
single address space with no kernel underneath to contain it, so corrupt C can
scribble over the OCaml heap and everything else. Pushing the OS into a safe
language shrinks the unsafe surface down to the runtime and the stubs; it does
not erase it.

There is an active research direction in _hardware-assisted unikernels_ that uses
CPU features to contain that residual C. Memory-safety hardware compartmentalises
the C so that a bug in it cannot reach the OCaml heap or escape its compartment.

The hypervisor is a second piece of the trusted base. KVM is hundreds of 
thousands of lines of C, also in the TCB of every unikernel on the host. A
separate line of CPU features (Intel TDX, AMD SEV-SNP, ARM CCA) reduces or
eliminates the trust placed in the hypervisor: the vision there is a unikernel
whose memory the hypervisor cannot read and whose execution it cannot tamper
with.