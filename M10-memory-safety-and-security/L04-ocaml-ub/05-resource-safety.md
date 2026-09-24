Resource Safety
===============

Memory safety is half the story. Real programs also hold _resources_ that are
not memory: file descriptors, sockets, database connections, mutex locks. Each
has the same acquire/use/release lifecycle as `malloc`/`free`, and the same
three bugs. 

A file descriptor is a small integer the kernel hands you, backed by a per-process
table entry with a hard, finite limit (often 1024 on Linux). The contract is
`open` then `close`; a long-running server that leaks one descriptor per request
dies with "too many open files".
