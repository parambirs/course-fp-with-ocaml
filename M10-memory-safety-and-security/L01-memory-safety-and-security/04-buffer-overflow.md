Buffer overflow (spatial)
=========================

In C, arrays do not carry their length at runtime. A copy into a buffer trusts
the caller to pass a length that fits; if the length is wrong (or attacker-
controlled), the copy walks past the buffer's end and overwrites whatever was
next in memory. `overflow.c` copies its argument into a 16-byte buffer with
`strcpy`, which does no bounds check, and keeps a marker value (`canary`) just
past it:

```C
volatile int canary = 0x600d;  /* sits just past `buf` */
char buf[16];

strcpy(buf, argv[1]);          /* no bounds check: copies verbatim */

printf("buf    = %s\n", buf);
printf("canary = 0x%x (expected 0x600d)\n", canary);
```

A short argument fits and the canary reads back `0x600d`. A long argument runs
past the 16 bytes and overwrites the neighbouring `canary` (and, further out,
the return address), so the program prints a corrupted canary and then 
crashes:

```
ocaml-vm:~/m10# ./overflow hello
buf    = hello
canary = 0x600d (expected 0x600d)

ocaml-vm:~/m10# ./overflow AAAAAAAAAAAAAAAAAAAAAAAAAAAA
buf    = AAAAAAAAAAAAAAAAAAAAAAAAAAAA
canary = 0x41414141 (expected 0x600d)
Segmentation fault
```

The `0x41414141` is four `A`s (`0x41`) sitting where the canary used to be: the
write went straight off the end of `buf`.

Real-world incident
-------------------

This bug class is as old as the networked internet. The 1988 Morris worm, one of 
the first internet worms, spread in part by smashing a fixed stack buffer in the 
BSD finger daemon: the daemon read a request with gets, which has no length 
argument and no bounds check, so an over-long request ran off the end and 
overwrote the return address. It disrupted a large fraction of the machines then 
on the internet and led directly to the founding of the first CERT. 

The canonical CVE on the read side of buffer overflow (an out-of-bounds read, or 
over-read) is Heartbleed (CVE-2014-0160) in OpenSSL, where a length field was 
used to copy bytes from a buffer without checking it against the buffer's real 
size.

Thirty-six years separate the two; the bug is the same.
