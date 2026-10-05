Common pitfalls
===============

## Pitfall 1: "Library OS = microkernel"
No. A microkernel moves the OS into user-space _processes_, with IPC between
them; the kernel itself shrinks but the user-kernel boundary stays. A library
OS removes the kernel as a separate component entirely and links OS functionality
directly into the application's address space.

## Pitfall 2: "Containers are basically library OSes"
Containers share the host kernel. The whole kernel is still there; containers
just give each application a different view of the userspace. A library OS has
no kernel at all, and (run as a guest) does not share a kernel with anyone.

## Pitfall 3: "A VM is just a process"
Functionally similar from the outside, structurally different. A process trusts
the host kernel completely and talks to it through hundreds of syscalls; a guest
trusts the hypervisor and talks to it through a handful of hypercalls. 

## Pitfall 4: "Rust would be better"
Rust is also fine; it is in the same memory-safe bucket, and unikernel projects
exist for it too. The reason MirageOS is in OCaml are partly historical (the
Cambridge community that built Xen also built Mirage), partly ecosystem (the
libraries), and partly fit: a GC'd functional language with a strong module 
system turns out to be a very good way to _assemble_ an OS. Neither language 
needs to be wrong for the other to be right.
