Uninitialised read (spatial)
============================

A C local, when allocated, holds whatever bytes were last at that location. 
Reading it before writing returns those leftover bytes. This does not crash and
does not corrupt anything; it just leaks. It is really a _read before write_; we
group it under spatial only because it reads bytes that are physically present
but not logically yours.

If the bytes encode a secret (a key, a password, an address that defeats ASLR),
the read leaks the secret. `uninit.c` writes a recognisable pattern into a buffer
in one function, then reads a _different_, never-written buffer over the same
stack slot in the next.

The bug itself is only these two lines:
```C
char leak[8];     /* storage allocated, contents unspecified */
putchar(leak[0]); /* BUG: read before any write */
```

The longer demonstration below adds `stash_secret` and a loop only so that the
otherwise unpredictable leftover bytes become recognisable in the output:

```C
void stash_secret(void) {
    char secret[32];
    for (int i = 0; i < 32; i++)
        secret[i] = "DEADBEEF"[i % 8];   /* leave a pattern behind */
}

void read_uninitialised(void) {
    char leak[32];                        /* never written to */
    for (int i = 0; i < 16; i++) putchar(leak[i]);
    putchar('\n');
}
```

`stash_secret` returns, but its stack bytes are not wiped; `read_uninitialised` 
declares `leak` over the same slot and reads it before writing, so it prints the 
leftover pattern:

```
ocaml-vm:~/m10# make uninit && ./uninit
uninitialised buffer: DEADBEEFDEADBEEF
```

In a real-program the leftover bytes are not a friendly string; they are whatever
the last caller left there, which is exactly how kernel info-leaks expose
secrets.

Real-world incident
-------------------

Uninitialised reads in Linux kernel networking code leaked kernel-stack bytes to 
userspace through packet padding; for example CVE-2017-7472.
