Solo5: a tender for unikernels
==============================

A full QEMU-KVM process is built to host arbitrary guests: Windows, a Linux
distribution, anything that expects a PCI bus, a BIOS, a CD-ROM drive. A 
unikernel needs none of that, and there is a piece of software built for exactly
this gap: __Solo5__, the _tender_ that production MirageOS deployments run on.
A tender is the small host-side program that tends one unikernel: it loads the
image, sets up the VM (or sandbox), attaches the virtual network and block
devices, and jumps to the entry point. No PCI emulation, no BIOS, no CD-ROM;
orders of magnitude less code than QEMU.

The interface Solo5 offers the unikernel is correspondingly tiny: console output,
a clock, network read/write, block read/write, yield, and exit. Six _hypercalls_
(the guest-to-tender call, the VM analogue of a syscall) are the entire ABI.

Notice what this does to the library-OS driver burden. The unikernel does not
drive a network card; it calls _net read_ and _net write_, and the tender, with
the host kernel's existing driver ecosystem underneath it, does the hard work of
talking to the real hardware. The guest ships no hardware drivers at all. 

Solo5 has several backends behind that one ABI:

Backend     Isolation mechanism     Typical use
-------     -------------------     -----------
solo5-hvt   KVM virtual machine     The canonical production target on Linux.
solo5-spt   Linux seccomp filter    Development; containerised environments where KVM is unavailable.
solo5-muen  Muen separation kernel  High-assurance / formally verified hosts.
solo5-xen   Xen hypervisor          Xen-based clouds and historic Xen deployments.

(`seccomp` is a Linux facility that restricts a process to an allow-list of 
system calls, so `solo5-spt` runs the unikernel as a tightly sandboxed ordinary
process, no hypervisor needed.)

The same unikernel image works against any of them. By default, picture 
`solo5-hvt` on KVM: that is what production deployments overwhelmingly use.

