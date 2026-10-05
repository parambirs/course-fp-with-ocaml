What the first two ingredients buy
==================================

_Between_ unikernel images, the hypervisor's guest boundary provides isolation
just as strong as the conventional user-kernel boundary, and arguably stronger,
because the hypervisor's API surface (six hypercalls) is so much smaller than
the Linux syscall surface. 

If you deploy two unikernels on the same host, a memory bug in unikernel A 
cannot reach unikernel B: the EPT does not map B's pages for A. Compare two
processes on one Linux kernel, where a single kernel CVE that escalates 
privilege from process A compromises the whole machine. (This is also what
separates VMs from containers: containers share the host kernel, so a kernel
CVE compromises every container on the host; a guest bug stays inside its 
guest.)

The satisfying way to record progress is to take the two cons from `01-kernel-
as-library.md` and strike through what no longer holds.

__Cons__:
1. No internal protection 
2. ~~Drivers all need to be rewritten~~

The second-half is gone: the tender's tiny device interface is all the unikernel
ever drives, and the host owns the real hardware. The surviving half, no 
protection _within_ one image, is what no hypervisor can fix, because the 
hypervisor sees only the outside of a guest. That is ingredient 3's job.
