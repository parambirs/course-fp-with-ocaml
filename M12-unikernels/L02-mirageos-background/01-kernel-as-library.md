Ingredient 1: the kernel as a library
=====================================

In the conventional stack, at the top is your application. Below it, 
configuration files, the language runtime, shared libraries, and then the kernel 
sitting between you and the hardware as an ambient supervisor. The user-kernel
boundary is a hard line: above it, your code runs with low privilege; below it,
kernel code runs with full hardware privilege. Crossing the line takes a syscall:
a controlled, privileged transition.

 ┌──────────────────────────────────────────────┐            
 │                   Process                    │            
 │┌─────────────────────┐ ┌────────────────────┐│            
 ││     Application     │ │   opam packages    ││          - A hard line between 
 │└─────────────────────┘ └────────────────────┘│            process and kernel. 
 │┌────────────────────────────────────────────┐│            
 ││          OCaml runtime (GC, Lwt)           ││            
 │└────────────────────────────────────────────┘│            
 │┌────────────┐ ┌─────────────┐ ┌─────────────┐│            
 ││   libc     │ │    libssl   │ │    libm     ││            
 │└────────────┘ └─────────────┘ └─────────────┘│            
 └──────────────────────────────────────────────┘            
 ┌────────────────────────────────────────────────────────┐ 
 │                       OS kernel                        │ 
 └────────────────────────────────────────────────────────┘ 
 ┌────────────────────────────────────────────────────────┐ 
 │                        Hardware                        │ 
 └────────────────────────────────────────────────────────┘  

In a library OS, that horizontal line _disappears_. The kernel functionality,
broken into libraries, is _inside_ your program's address space. Drawn as boxes,
the picture is one big container labelled "kernel" (in name only) with the
application, the language runtime, the shared libraries, and the new libraries
(the scheduler, the network stack, the storage stack, the device drivers) all
inside it. There is no separate layer underneath. The CPU executes everything
in one address space, in one privilege mode.

  ┌────────────────────────────────────────────────┐           
  │            OS kernel (just a name)             │           
  │                                                │           
  │ ┌─────────────────────┐ ┌────────────────────┐ │           
  │ │     Application     │ │   opam packages    │ │           
  │ └─────────────────────┘ └────────────────────┘ │           
  │ ┌────────────────────────────────────────────┐ │           
  │ │          OCaml runtime (GC, Lwt)           │ │           
  │ └────────────────────────────────────────────┘ │           
  │ ┌────────────┐ ┌─────────────┐ ┌─────────────┐ │           
  │ │   libc     │ │    libssl   │ │    libm     │ │           
  │ └────────────┘ └─────────────┘ └─────────────┘ │           
  │ ┌────────────┐ ┌─────────────┐ ┌─────────────┐ │           
  │ │  libsched  │ │    libnet   │ │    libfs    │ │           
  │ └────────────┘ └─────────────┘ └─────────────┘ │           
  └────────────────────────────────────────────────┘           
  ┌──────────────────────────────────────────────────────────┐ 
  │                        Hardware                          │ 
  └──────────────────────────────────────────────────────────┘ 

The practical consequences of this small conceptual move are large:
1. __Single address space:__ All code, including what used to be "kernel" code,
  runs in the same virtual-address space. A pointer from the application can 
  reach into the network stack; a pointer from the network stack can reach into
  the application. There is no MMU-enforced boundary between them.
2. __Single calling convention:__ A network send is no longer a syscall with
  register-marshalling and a trap into ring 0; it is a function call. The
  compiler can inline across it. There is essentially no cost of "crossing the
  kernel".
3. __Application-selected libraries:__ The application picks which libraries to
  link: the memory allocator (the GC, for OCaml), the scheduler, the network
  stack, a file system only if it stores anything, the device drivers. If it
  needs only TCP/IP and no filesystem, it links only the network library. The
  "kernel" that ends up in the binary is _only_ the parts the application uses.

The last point directly addresses the iceberg from last lecture. A library-OS
application that does not use a USB stack does not have a USB stack in its image.
The runtime shrinks to what the application actually exercises, and so does the
attack surface: the trusted computing base is now the size of what you link.

This is not a new idea. In the 1990s two academic projects built serious library
OSes: __Nemesis__ (Cambridge and Glasgow, built for multimedia workloads that
needed predictable latency) and __Exokernel__ (MIT; the SOSP 1995 paper argues
the OS should only multiplex hardware securely and let applications bring 
everything else as libraries). Both ran and produced theses and papers but neither
displaced the monolithic kernel. The reason were the __device drivers__: every
device in the world needs a driver, the Linux community maintains them 
collectively, and no research group can keep pace with that volume on its own.

Later industrial efforts (Microsoft's Drawbridge, the Graphene/Gramine line,
NetBSD's rump kernels) found security-sensitive niches for the same idea, and
one production system, __ClickOS__ (NEC Labs and Politehnica Bucharest, NSDI
2014), showed a library-OS guest doing line-rate network middlebox work in a few
megabytes per instance. The pattern across all of them: the library OS works
where the workload is narrow, and it needs _something else_ to own the drivers.

So the balance sheet for ingredient 1 has real wins (application-level hardware
control, a TCB the size of what you link, syscall-free performance) and two cons
we cannot wave away:
1. __No internal protection:__ with no MMU wall inside the image, a wild pointer 
  in the application can corrupt the scheduler's run queue or the network stack's 
  buffers, and nothing in hardware stops it. 
2. __Drivers all need to be rewritten:__ No project outside the Linux mainline 
  can sustain that. No way to reuse Linux's drivers wholesale.
