Ingredient 2: virtualisation
============================

Virtualisation is the technology that lets multiple operating systems run on the
same physical machine, each believing it has the whole machine to itself. The
piece of software that maintains that illusion is a _hypervisor_ (equivalently,
a Virtual Machine Monitor, VMM); each guest runs in a _virtual machine_ with
what looks like its own CPU, memory, disks, and network cards. The idea goes
back to IBM in the 1960s, the modern era starts with _Xen and the Art of
Virtualization_ (SOSP 2003), and every cloud provider today runs customer
workloads exactly this way: your EC2 instance is a guest OS on a hypervisor.
Hardware support added in the mid-2000s made the illusion cheap; a guest costs
only a few percent over bare metal.

- Multiple VMs share one physical machine, __isolated by the hypervisor__.
- For the library OS, two gifts: __protection between guests__, and __someone
  else owns real drivers__.

What the hardware provides
--------------------------

Two hardware mechanisms virtualisation builds on (both predate it by decades):
1. __Privilege levels:__ The CPU runs in one of a small number of privilege
  levels; x86 calls them _rings_. Ordinary code runs in ring 3, where it cannot
  touch devices or change memory mappings. The kernel runs in ring 0, where it
  can do everything. The only way from ring 3 to ring 0 is a controlled trap:
  a system call switches the CPU into ring 0 at a kernel-chosen address, the 
  kernel does the privileged work, and execution returns. The kernel/user split 
  is not a software convention; rings are how the hardware enforces it.
2. __Page tables:__ Every memory access a process makes goes through a 
  translation table, set up by the kernel and walked by the hardware, that maps
  the process's _virtual_ addresses onto _physical_ memory. A process cannot so
  much as name a page its table does not map, which is why one process cannot
  read another's memory.

# What the 2005 extensions add: one more level, for the hypervisor

Intel's VT-x (2005) and AMD's AMD-V (2006) add a mode below ring 0 (informally,
the hypervisor's "ring -1") and _extended page tables_ (EPT), a second, hardware-
managed layer of translation that maps each guest's "physical" memory onto real
machine pages. With both in place, a guest kernel runs in its own ring 0 and
manages its own page tables, never noticing that its physical memory is itself
virtual. The hypervisor controls kernels exactly the way a kernel controls
processes: it sits one privilege level below, owns its own layer of translation,
and privileged operations trap down to it. (Before these extensions, software-
only virtualisation existed, think VMware in the late 1990s, but it required
heroic binary translation; after them, a guest costs only a few percent over
bare metal.)

┌───────────────────────────────────────┐ 
│    Processes          ring 3          │ sees only what its page table maps └───────────────────────────────────────┘ 
┌───────────────────────────────────────┐ 
│    Kernel             ring 0          │ owns the page tables, one per process
└───────────────────────────────────────┘ 
┌───────────────────────────────────────┐ 
│    Hypervisor       VT-x root mode    │ owns the EPT, one per guest (added 2005)
└───────────────────────────────────────┘ 

