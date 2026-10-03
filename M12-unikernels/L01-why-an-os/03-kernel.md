How big is the kernel?
======================

Modern monolithic kernels are large. _Very_ large. The Linux kernel 5.11 source
release contained roughly 30.14 million lines of code. Windows is widely 
reported to be in the neighbourhood of 50 million. For context, the entire
codebase of a complex commercial product like Adobe Photoshop is in the low
millions of lines.

If you break Linux down by subdirectory, an overwhelming proportion of the bulk
is in `drivers/`. That single directory accounts for around 60 percent of the
entire kernel. Networking, filesystems, the core scheduler, memory management,
the architecture-specific layers, the crypto subsystem: all combined, they are
still less than half of the total.

This is not because drivers are particularly complicated. It is because there
are so many of them. Every USB device every shipped, every wireless chipset,
every legacy parallel port, every storage controller, every camera, every GPU,
every keyboard variant, every networking ASIC, every BIOS variant on every
laptop manufactured since the early 1990s: each one has a driver upstream. The
kernel carries them all so that any user, on any machine, can boot Linux and
have everything Just Work.

It means the _Trusted Computing Base_ you run every day is growing monotonically,
and every new line is a candidate location for a CVE (a publicly catalogued
security vulnerability). Every new driver brings new pointer arithmetic, new
lifetimes to track, new buffer boundaries to honour.

A worked trace: serving one HTTP request
----------------------------------------

A static-file web server gets one HTTP request. What kernel services does the
request touch before the response goes back out on the wire? At a minimum:
- The TCP/IP stack accepts the connection (one `accept`).
- The scheduler picks the server process from the run queue.
- The page-table layer maps the request buffer into the process's address space.
- The VFS (virtual filesystem) layer routes a `read` to the page cache, which (
  on a cache hit) hands back the file contents without a disk touch.
- The TCP/IP stack frames the response, the network driver pushes packets onto
  the wire.
- The scheduler suspends the process while it waits for the next request.

Every one of those bullets is thousands or tens of thousands of lines of kernel
C. Your server's own code is a few hundred lines of bookkeeping. The ratio of
"your code" to "OS code touched per request" is on the order of 1 to 10,000.

The monolithic iceberg
----------------------

The mental picture from this lecture is the _monolithic OS iceberg_. Above the
waterline is the small piece you can see: the code you actually want to run.
Below the waterline is the much larger mass you cannot see: drivers, scheduling,
paging, filesystems, network stacks, all the parts of the kernel and the 
userspace libraries that your runtime quietly depends on, almost none of which
you ever asked for.

The Trusted Computing Base, or TCB, is the set of components your security
argument depends on. If any piece of the TCB is broken, the security of the 
whole system is broken. For a typical modern server, the TCB includes the
firmware, the hypervisor, the kernel, the language runtime, every shared library
the application links against, and the application itself. The application is
the smallest piece. The kernel is the largest. And every line of code in the TCB
is a line that, if compromised, can defeat the whole stack.


