The stack picture
=================

When you type `./hello-world` and press enter, your two-line program runs on top
of a stack of software that is mostly invisible to you. Reading from the
application down, the layers are:
1. __Application.__ Your code. Usually the smallest layer.
2. __Configuration files.__ Settings the application reads on startup.
3. __Language runtime.__ For a C program this is `libc` plus the thread library
  and the dynamic loader. For Java it is the JVM. For Python it is the CPython
  interpreter. For OCaml it is the OCaml runtime (the GC, the I/O wrappers, the
  FFI stubs).
4. __Shared libraries.__ OpenSSL for TLS, the C math library, perhaps a database
  client library, all linked dynamically at process start.
5. __Kernel.__ Linux, Windows NT, or XNU on macOS. Schedules processes, manages
  memory, drives devices, brokers system calls.
6. __Hypervisor.__ On a cloud VM, this is the layer that lets many guest OSes
  share the physical machine: KVM, Xen, Hyper-V. On a bare-metal install you
  can skip this layer mentally; on every cloud provider on the planet, it is
  there.
7. __Firmware.__ The boot ROM and microcode burned into the hardware that wakes
  up first when you press the power button.

That is six layers of other people's code between your `printf` and the silicon.
Each layer was written by a different community at a different time with 
different goals. Each adds its own assumptions, its own bugs, and its own attack
surface.

The part that you actually wrote and want to run, is overwhelmingly outnumbered
by the layers below it. The "iceberg" metaphor is apt: the code you want to run
is the tip; the code your operating system insists you need is the giant mass
underwater.
