Hypervisors
===========

The textbook taxonomy splits hypervisors in two
- A __type 1__ (bare-metal) hypervisor runs directly on the hardware, and every
  operating system on the machine is a guest above it; Xen, VMWare ESXi, and
  Microsoft's Hyper-V are the classic examples, and this is the shape clouds run.
- A __type 2__ (hosted) hypervisor is an application on a conventional host OS,
  borrowing the host's drivers and scheduler; VirtualBox and VMWare Workstation
  are the familiar examples, and this is the shape developer laptops run.

The hypervisor you will actually meet (in this course) is __Linux KVM__ (Kernel-
based Virtual Machine), and it blurs the taxonomy: KVM is a kernel module that
exposes the hardware extensions to userspace, and loading it turns the running
Linux kernel itself into a type 1 hypervisor. The machine keeps being an
ordinary Linux box, but any Linux process can now create and run a VM. For each
VM there is one host userspace process holding the guest: conventionally __QEMU__,
the program that emulates whatever hardware the guest expects (a PCI bus, a disk
controller, a serial port) and asks KVM to run the guest's code on the real CPU.
The guest's kernel and applications run inside that process, isolated by the EPT;
the KVM module in the host kernel does the privileged work. KVM ships with
mainline Linux, and it is what every major cloud runs underneath its Linux VM
offerings.
