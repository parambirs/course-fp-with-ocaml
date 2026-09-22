Double-free (temporal)
======================

A program frees the same block twice:

```C
char *buf = malloc(64);
free(buf);
free(buf);    /* UB: the block is already on the free list */
```

The second `free` corrupts the allocator's bookkeeping, often in ways an attacker
can steer to make a future `malloc` return a pointer they chose.

Real-world incident
-------------------

CVE-2021-3711, a double-free in OpenSSL's SM2 decryption, is a recent example.
