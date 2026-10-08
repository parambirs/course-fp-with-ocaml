Footprint
=========

Property             Suresh               Typical Linux web service
--------             ------               -------------------------
Binary on disk       7.6 MiB              50-200 MiB (interpreter + libs)
RAM at idle          ~14 MiB              50-500 MiB
Boot time            ~0.1 s               5-30 s (kernel + init + service)
Processes inside     1 (the app itself)   dozens (init, sshd, agents, etc.)
Open TCP listeners   1 (port 8080)        several (sshd, metrics, the app, ...)
Shell access         none                 yes

Roughly 10x smaller on disk and RAM; ~100x faster to boot.

The "Suresh" column is a single unikernel image. The "Typical Linux" column is
a stock cloud VM running a containerised version of the same app.
